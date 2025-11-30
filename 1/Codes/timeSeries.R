## ================================================
## Serie temporali "intuitive" con dati Meteostat
## Roma/Ciampino (ID 16239) - ultimi N anni completi
## Base R + ggplot2 (NO tidyverse)
## ================================================

## --- Pacchetto per grafici ---
if (!requireNamespace("ggplot2", quietly = TRUE)) install.packages("ggplot2")
library(ggplot2)

## --- Parametri ---
station_id <- "16239"                                # Roma/Ciampino
last_full  <- as.POSIXlt(Sys.Date())$year + 1900 - 1 # ultimo anno completo
n_years    <- 6                                      # quanti anni completi usare
years_vec  <- seq.int(last_full - (n_years - 1), last_full)

## --- Lettura robusta Meteostat (bulk daily, CSV.gz) ---
read_one_year <- function(yr, stid) {
  url_csv <- sprintf("https://data.meteostat.net/daily/%d/%s.csv.gz", yr, stid)
  tmp <- tempfile(fileext = ".csv.gz")
  utils::download.file(url_csv, destfile = tmp, mode = "wb", quiet = TRUE)
  con <- gzfile(tmp, open = "rt")
  on.exit(try(close(con), silent = TRUE), add = TRUE)
  dat <- utils::read.csv(con, stringsAsFactors = FALSE)
  
  # costruisci la data (due possibili schemi)
  if ("time" %in% names(dat)) {
    x <- dat$time
    d <- as.Date(x)
    bad <- is.na(d) & nchar(x) == 8L
    if (any(bad)) d[bad] <- as.Date(x[bad], "%Y%m%d")
  } else if (all(c("year","month","day") %in% names(dat))) {
    y <- sprintf("%04d", as.integer(dat$year))
    m <- sprintf("%02d", as.integer(dat$month))
    dd <- sprintf("%02d", as.integer(dat$day))
    d <- as.Date(paste(y, m, dd, sep = "-"))
  } else {
    stop("Schema data non riconosciuto")
  }
  
  data.frame(
    date = d,
    year = as.integer(format(d, "%Y")),
    month = as.integer(format(d, "%m")),
    tmax = suppressWarnings(as.numeric(dat$tmax)),  # °C
    prcp = suppressWarnings(as.numeric(dat$prcp))   # mm/giorno
  )
}

## --- Scarica più anni e unisci (base R) ---
df_list <- vector("list", length(years_vec))
for (i in seq_along(years_vec)) {
  df_list[[i]] <- read_one_year(years_vec[i], station_id)
}
df <- do.call(rbind, df_list)

## --- Pulisci NA e ordina ---
ok <- !is.na(df$date) & (!is.na(df$tmax) | !is.na(df$prcp))
df <- df[ok, ]
df <- df[order(df$date), ]

## === Helper grafico (tema) ===
nice_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title      = element_text(face = "bold", size = 16, margin = margin(b=6)),
    plot.subtitle   = element_text(color = "#555555", margin = margin(b=8)),
    plot.caption    = element_text(size = 9, color = "#777777"),
    panel.grid.minor= element_blank(),
    panel.grid.major= element_line(linewidth = 0.25, color = "#e7e7e7")
  )

## === 1) TREND + SMOOTHING su Tmax (MA 30g + LOESS) ===
## MA con stats::filter (centro=TRUE) e LOESS con span=0.2
tmax <- df$tmax
# finestra 30 giorni: per bordi, otteniamo NA
ma30 <- as.numeric(stats::filter(tmax, rep(1/30, 30), sides = 2))
# LOESS su punti non NA
ok_loess <- !is.na(tmax)
lo_fit <- stats::loess(tmax[ok_loess] ~ as.numeric(df$date[ok_loess]), span = 0.2)
lo_pred <- rep(NA_real_, length(tmax))
lo_pred[ok_loess] <- predict(lo_fit)

p_trend <- ggplot(df, aes(x = date, y = tmax)) +
  geom_line(color = "#BBBBBB", linewidth = 0.5) +                               # serie grezza
  geom_line(aes(y = ma30), color = "#1F77B4", linewidth = 1, na.rm = TRUE) +   # MA 30g
  geom_line(aes(y = lo_pred), color = "#D62728", linewidth = 1, na.rm = TRUE) +# LOESS
  labs(
    title = sprintf("Tmax — Trend e smoothing (%d–%d)", min(df$year), max(df$year)),
    subtitle = "Grigio: serie grezza • Blu: media mobile 30g • Rosso: LOESS (span=0.2)",
    x = NULL, y = "Temperatura massima (°C)",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## === 2) STAGIONALITÀ: Pioggia — boxplot per mese (tutti gli anni) ===
## mostra la distribuzione giornaliera (molti 0), mediana e coda
base_box <- data.frame(
  month = factor(format(df$date, "%b"), levels = unique(format(
    as.Date(sprintf("2000-%02d-01", 1:12)), "%b"))),
  prcp = df$prcp
)
p_season <- ggplot(base_box, aes(x = month, y = prcp, fill = month)) +
  geom_boxplot(outlier.alpha = 0.35, width = 0.6, color = "#4F4F4F", linewidth = 0.3) +
  scale_fill_brewer(palette = "Set3", guide = "none") +
  labs(
    title = "Pioggia giornaliera — Stagionalità (tutti gli anni)",
    subtitle = "Boxplot per mese: linea nel box = mediana; code = variabilità stagionale",
    x = NULL, y = "mm/giorno",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## === 3) VARIABILITÀ INTERANNUALE: Totali annui di pioggia ===
## aggrega con base R
ann_tot <- aggregate(prcp ~ year, data = df, FUN = function(x) sum(x, na.rm = TRUE))
p_annual <- ggplot(ann_tot, aes(x = factor(year), y = prcp)) +
  geom_col(fill = "#7FB3D5", color = "#2874A6", linewidth = 0.3) +
  geom_text(aes(label = sprintf("%.0f", prcp)), vjust = -0.4, size = 3.2) +
  labs(
    title = "Pioggia: variabilità interannuale",
    subtitle = "Totale annuo (mm) per ciascun anno del campione",
    x = NULL, y = "mm/anno",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme + coord_cartesian(ylim = c(0, max(ann_tot$prcp) * 1.15))

## === 4) ANOMALIE di Tmax rispetto a climatologia mensile del periodo ===
## Climatologia mensile (media su tutti gli anni disponibili)
clim_tmax <- aggregate(tmax ~ month, data = df, FUN = function(x) mean(x, na.rm = TRUE))
## allinea per mese
anom <- tmax - clim_tmax$tmax[match(df$month, clim_tmax$month)]
p_anom <- ggplot(data.frame(date = df$date, anom = anom), aes(x = date, y = anom)) +
  geom_hline(yintercept = 0, color = "#999999", linewidth = 0.6) +
  geom_line(color = "#D35400", linewidth = 0.9) +
  labs(
    title = "Anomalie di Tmax rispetto alla climatologia mensile del periodo",
    subtitle = "Valore giornaliero − media del mese calcolata sul campione (tutti gli anni)",
    x = NULL, y = "°C (anomalia)",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## === 5) DISCONTINUITÀ (simulata) e mediana mobile ===
## Simula un cambio strumento: +1.5°C da una certa data
df_break <- df[!is.na(df$tmax), c("date","tmax")]
break_date <- df_break$date[round(nrow(df_break) * 0.55)]
tmax_step <- ifelse(df_break$date >= break_date, df_break$tmax + 1.5, df_break$tmax)

## mediana mobile (finestra dispari) per enfatizzare il salto
med31 <- stats::runmed(tmax_step, k = 31, endrule = "median")  # robusto

p_break <- ggplot(data.frame(date = df_break$date, t = tmax_step, m = med31), aes(x = date)) +
  geom_line(aes(y = t), color = "#CCCCCC", linewidth = 0.5) +
  geom_line(aes(y = m), color = "#8E44AD", linewidth = 1) +
  geom_vline(xintercept = as.numeric(break_date), linetype = "dashed", color = "#2C3E50") +
  annotate("label", x = break_date, y = max(tmax_step, na.rm = TRUE),
           label = "Cambio strumento (simulato)", vjust = 1.1, label.size = 0,
           fill = "white", color = "#2C3E50", size = 3.8) +
  labs(
    title = "Discontinuità di misura (simulata) e lettura robusta",
    subtitle = "Grigio: serie con salto artificiale • Viola: mediana mobile (31 gg)",
    x = NULL, y = "Temperatura massima (°C)",
    caption = "Fonte: Meteostat (bulk daily)"
  ) + nice_theme

## --- Salvataggio PDF ---
out_dir <- "fig"
if (!dir.exists(out_dir)) dir.create(out_dir)
dev_fun <- if (capabilities("cairo")) grDevices::cairo_pdf else grDevices::pdf

ggsave(file.path(out_dir, "trend_smoothing_tmax.pdf"),
       plot = p_trend, width = 9, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, "seasonality_prcp_box.pdf"),
       plot = p_season, width = 8.5, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, "annual_prcp_totals.pdf"),
       plot = p_annual, width = 8.5, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, "anomalies_tmax.pdf"),
       plot = p_anom, width = 9, height = 5.5, units = "in", dpi = 300, device = dev_fun)

ggsave(file.path(out_dir, "discontinuity_demo.pdf"),
       plot = p_break, width = 9, height = 5.5, units = "in", dpi = 300, device = dev_fun)

cat("PDF creati in 'fig/':\n",
    " - trend_smoothing_tmax.pdf\n",
    " - seasonality_prcp_box.pdf\n",
    " - annual_prcp_totals.pdf\n",
    " - anomalies_tmax.pdf\n",
    " - discontinuity_demo.pdf\n")
