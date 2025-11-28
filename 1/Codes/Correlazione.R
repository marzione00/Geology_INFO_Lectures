## =========================
## Correlazione (positiva / negativa / ~zero)
## Dati giornalieri Meteostat – Roma/Ciampino (ultimo anno completo)
## Base R + ggplot2 (niente tidyverse)
## =========================

## ---- Pacchetti minimi ----
if (!requireNamespace("ggplot2", quietly = TRUE)) install.packages("ggplot2")
library(ggplot2)

## ---- Parametri ----
station_id <- "16239"                                           # Roma/Ciampino
year_use   <- as.POSIXlt(Sys.Date())$year + 1900 - 1            # ultimo anno completo
url_csv    <- sprintf("https://data.meteostat.net/daily/%d/%s.csv.gz", year_use, station_id)

## ---- Scarica su file temporaneo (BINARIO) ----
tmp <- tempfile(fileext = ".csv.gz")
utils::download.file(url_csv, destfile = tmp, mode = "wb", quiet = TRUE)

## ---- Leggi CSV compresso in modalità testo ----
con <- gzfile(tmp, open = "rt")
on.exit(try(close(con), silent = TRUE), add = TRUE)
dat <- utils::read.csv(con, stringsAsFactors = FALSE)

## ---- Costruisci la data a seconda dello schema (robusto) ----
make_date <- function(df) {
  if ("time" %in% names(df)) {
    x <- df$time
    d <- as.Date(x)                         # ISO 8601 (YYYY-MM-DD)
    bad <- is.na(d) & nchar(x) == 8L       # fallback YYYYMMDD
    if (any(bad)) d[bad] <- as.Date(x[bad], "%Y%m%d")
    d
  } else if (all(c("year","month","day") %in% names(df))) {
    y <- sprintf("%04d", as.integer(df$year))
    m <- sprintf("%02d", as.integer(df$month))
    d <- sprintf("%02d", as.integer(df$day))
    as.Date(paste(y, m, d, sep = "-"))
  } else {
    stop("Schema data non riconosciuto: attesi 'time' oppure 'year, month, day'")
  }
}

## ---- Estrai variabili utili (base R) ----
date <- make_date(dat)
tmax <- suppressWarnings(as.numeric(dat$tmax))
tmin <- suppressWarnings(as.numeric(dat$tmin))
tsun <- suppressWarnings(as.numeric(dat$tsun))  # minuti di sole (può mancare)
cldc <- suppressWarnings(as.numeric(dat$cldc))  # % copertura nuvolosa
rhum <- suppressWarnings(as.numeric(dat$rhum))  # % umidità relativa
wspd <- suppressWarnings(as.numeric(dat$wspd))  # km/h
pres <- suppressWarnings(as.numeric(dat$pres))  # hPa

## ---- Helper: costruisci df x-y pulito ----
mk_xy <- function(x, y) {
  ok <- !is.na(x) & !is.na(y)
  data.frame(x = x[ok], y = y[ok])
}

## ---- Helper: calcolo correlazione e posizione annotazione (solo numero grande) ----
ann_val <- function(df) {
  if (!nrow(df)) return(list(label = "NA", x = NA_real_, y = NA_real_))
  r  <- suppressWarnings(cor(df$x, df$y))
  rtxt <- if (is.na(r)) "NA" else sprintf("%.2f", r)
  xmin <- min(df$x); xmax <- max(df$x); xr <- xmax - xmin
  ymin <- min(df$y); ymax <- max(df$y); yr <- ymax - ymin
  list(label = rtxt, x = xmin + 0.05*xr, y = ymax - 0.05*yr)
}

## ---- Tema e colori ----
nice_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16, margin = margin(b=6)),
    plot.subtitle = element_text(color = "#555555", margin = margin(b=8)),
    plot.caption  = element_text(size = 9, color = "#777777"),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(linewidth = 0.25, color = "#e7e7e7")
  )

col_pos <- "#2E86AB"  # positiva (blu)
col_neg <- "#D62728"  # negativa (rosso)
col_nul <- "#6C757D"  # ~zero (grigio)

## ---- 1) Correlazione POSITIVA ----
## Preferisci tmax ~ tsun; se tsun mancante, fallback tmax ~ tmin
use_tsun <- sum(!is.na(tsun)) >= 50
df_pos <- if (use_tsun) mk_xy(tsun, tmax) else mk_xy(tmin, tmax)
lab_x_pos <- if (use_tsun) "Sole (min/gg)" else "Temperatura minima (°C)"
lab_y_pos <- "Temperatura massima (°C)"
ann1 <- ann_val(df_pos)

p_pos <- ggplot(df_pos, aes(x = x, y = y)) +
  geom_point(alpha = 0.6, size = 1.8, color = col_pos) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.9, color = col_pos) +
  annotate("text", x = ann1$x, y = ann1$y, label = ann1$label,
           size = 9, fontface = "bold", color = col_pos) +
  labs(
    title = sprintf("Positiva — %d", year_use),
    x = lab_x_pos, y = lab_y_pos,
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ---- 2) Correlazione NEGATIVA ----
## Preferisci cldc ~ tsun; se tsun mancante, fallback rhum ~ tmax
if (use_tsun && sum(!is.na(cldc)) >= 50) {
  df_neg <- mk_xy(tsun, cldc)
  lab_x_neg <- "Sole (min/gg)"; lab_y_neg <- "Nuvolosità (%)"
} else {
  df_neg <- mk_xy(tmax, rhum)
  lab_x_neg <- "Temperatura massima (°C)"; lab_y_neg <- "Umidità (%)"
}
ann2 <- ann_val(df_neg)

p_neg <- ggplot(df_neg, aes(x = x, y = y)) +
  geom_point(alpha = 0.6, size = 1.8, color = col_neg) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.9, color = col_neg) +
  annotate("text", x = ann2$x, y = ann2$y, label = ann2$label,
           size = 9, fontface = "bold", color = col_neg) +
  labs(
    title = sprintf("Negativa — %d", year_use),
    x = lab_x_neg, y = lab_y_neg,
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ---- 3) Correlazione VICINO A ZERO ----
df_nul <- mk_xy(pres, wspd)
ann3 <- ann_val(df_nul)

p_nul <- ggplot(df_nul, aes(x = x, y = y)) +
  geom_point(alpha = 0.6, size = 1.8, color = col_nul) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.9, color = col_nul) +
  annotate("text", x = ann3$x, y = ann3$y, label = ann3$label,
           size = 9, fontface = "bold", color = col_nul) +
  labs(
    title = sprintf("Vicino a zero — %d", year_use),
    x = "Pressione (hPa)", y = "Vento (km/h)",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## ---- Salvataggio PDF (font vettoriali) ----
out_dir <- "fig"
if (!dir.exists(out_dir)) dir.create(out_dir)

fn_pos <- file.path(out_dir, sprintf("cor_pos_%d.pdf", year_use))
fn_neg <- file.path(out_dir, sprintf("cor_neg_%d.pdf", year_use))
fn_nul <- file.path(out_dir, sprintf("cor_zero_%d.pdf", year_use))

## Se Cairo è disponibile, usa cairo_pdf (testo più nitido); altrimenti pdf standard
dev_fun <- if (capabilities("cairo")) grDevices::cairo_pdf else grDevices::pdf

ggsave(fn_pos, plot = p_pos, width = 9, height = 6, units = "in", dpi = 300, device = dev_fun)
ggsave(fn_neg, plot = p_neg, width = 9, height = 6, units = "in", dpi = 300, device = dev_fun)
ggsave(fn_nul, plot = p_nul, width = 9, height = 6, units = "in", dpi = 300, device = dev_fun)

cat("PDF salvati in:", normalizePath(out_dir), "\n",
    basename(fn_pos), "\n", basename(fn_neg), "\n", basename(fn_nul), "\n")


