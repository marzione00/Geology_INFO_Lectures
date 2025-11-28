## =========================
## Scale e trasformazioni: log (pioggia) e z–score (temperatura)
## + serie temperatura NON standardizzata per confronto
## Dati giornalieri Meteostat – Roma/Ciampino (ultimo anno completo)
## Base R + ggplot2 (no tidyverse)
## =========================

## -- Pacchetto per grafici --
if (!requireNamespace("ggplot2", quietly = TRUE)) install.packages("ggplot2")
library(ggplot2)

## -- Parametri & download Meteostat (daily, CSV.gz) --
station_id <- "16239"                                           # Roma/Ciampino
year_use   <- as.POSIXlt(Sys.Date())$year + 1900 - 1            # ultimo anno completo
url_csv    <- sprintf("https://data.meteostat.net/daily/%d/%s.csv.gz", year_use, station_id)

tmp <- tempfile(fileext = ".csv.gz")
utils::download.file(url_csv, destfile = tmp, mode = "wb", quiet = TRUE)

con <- gzfile(tmp, open = "rt")
on.exit(try(close(con), silent = TRUE), add = TRUE)
dat <- utils::read.csv(con, stringsAsFactors = FALSE)

## -- Costruzione data (robusto a 'time' o a year/month/day) --
make_date <- function(df) {
  if ("time" %in% names(df)) {
    x <- df$time
    d <- as.Date(x)
    bad <- is.na(d) & nchar(x) == 8L
    if (any(bad)) d[bad] <- as.Date(x[bad], "%Y%m%d")
    d
  } else if (all(c("year","month","day") %in% names(df))) {
    y <- sprintf("%04d", as.integer(df$year))
    m <- sprintf("%02d", as.integer(df$month))
    d <- sprintf("%02d", as.integer(df$day))
    as.Date(paste(y, m, d, sep = "-"))
  } else stop("Schema data non riconosciuto")
}

date <- make_date(dat)
prcp <- suppressWarnings(as.numeric(dat$prcp))  # mm/giorno
tmax <- suppressWarnings(as.numeric(dat$tmax))  # °C

## -- Pulisci NA e ordina per data --
ok <- !is.na(date) & !is.na(prcp) & !is.na(tmax)
date <- date[ok]; prcp <- prcp[ok]; tmax <- tmax[ok]
ord  <- order(date)
date <- date[ord]; prcp <- prcp[ord]; tmax <- tmax[ord]

## ===== Tema e colori =====
nice_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16, margin = margin(b=6)),
    plot.subtitle = element_text(color = "#555555", margin = margin(b=8)),
    plot.caption  = element_text(size = 9, color = "#777777"),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(linewidth = 0.25, color = "#e7e7e7")
  )

col_raw  <- "#7FB3D5"
col_log  <- "#1B9E77"
col_tmax <- "#D35400"

## ===== 1) Pioggia: grezza vs log1p =====
prcp_log1p <- log1p(prcp)

p_hist_raw <- ggplot(data.frame(prcp = prcp), aes(x = prcp)) +
  geom_histogram(bins = 40, fill = col_raw, color = "#2874A6", linewidth = 0.3) +
  labs(
    title = sprintf("Pioggia giornaliera (mm) — %d", year_use),
    subtitle = "Distribuzione grezza (molti zeri, coda a destra)",
    x = "mm/giorno", y = "Frequenza",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

p_hist_log <- ggplot(data.frame(prcp_log1p = prcp_log1p), aes(x = prcp_log1p)) +
  geom_histogram(bins = 40, fill = col_log, color = "#116149", linewidth = 0.3) +
  labs(
    title = sprintf("Trasformazione log1p(pioggia) — %d", year_use),
    subtitle = "Riduce l'asimmetria e mette in evidenza differenze relative",
    x = "log(1 + mm/giorno)", y = "Frequenza",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ===== 2) Temperatura massima: NON standardizzata (serie originale) =====
tmax_mean <- mean(tmax)
p_tmax_raw <- ggplot(data.frame(date = date, tmax = tmax), aes(x = date, y = tmax)) +
  geom_hline(yintercept = tmax_mean, color = "#888888", linewidth = 0.6) +
  geom_line(linewidth = 0.9, color = col_tmax) +
  labs(
    title = sprintf("Temperatura massima (°C) — %d", year_use),
    subtitle = "Serie originale (linea grigia = media annua)",
    x = NULL, y = "°C",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ===== 3) Temperatura massima: z–score =====
tmax_sd <- sd(tmax)
tmax_z  <- (tmax - tmax_mean) / tmax_sd

p_z <- ggplot(data.frame(date = date, z = tmax_z), aes(x = date, y = z)) +
  geom_hline(yintercept = 0, color = "#888888", linewidth = 0.6) +
  geom_hline(yintercept = c(-2, 2), color = "#BBBBBB", linetype = "dashed", linewidth = 0.5) +
  geom_line(linewidth = 0.9, color = col_tmax) +
  labs(
    title = sprintf("z–score temperatura massima — %d", year_use),
    subtitle = "z = (Tmax − media) / sd — unità in deviazioni standard",
    x = NULL, y = "z",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ===== Salvataggi PDF =====
out_dir <- "fig"
if (!dir.exists(out_dir)) dir.create(out_dir)
dev_fun <- if (capabilities("cairo")) grDevices::cairo_pdf else grDevices::pdf

ggsave(file.path(out_dir, sprintf("hist_pioggia_%d.pdf", year_use)),
       plot = p_hist_raw, width = 8.5, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, sprintf("hist_pioggia_log1p_%d.pdf", year_use)),
       plot = p_hist_log, width = 8.5, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, sprintf("tmax_raw_%d.pdf", year_use)),
       plot = p_tmax_raw, width = 9, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, sprintf("zscore_tmax_%d.pdf", year_use)),
       plot = p_z, width = 9, height = 5.5, units = "in", dpi = 300, device = dev_fun)

cat("PDF salvati in 'fig/':\n",
    sprintf(" - hist_pioggia_%d.pdf\n", year_use),
    sprintf(" - hist_pioggia_log1p_%d.pdf\n", year_use),
    sprintf(" - tmax_raw_%d.pdf\n", year_use),
    sprintf(" - zscore_tmax_%d.pdf\n", year_use))

