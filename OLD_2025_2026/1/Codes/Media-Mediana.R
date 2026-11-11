## ===== Solo per i grafici =====
if (!requireNamespace("ggplot2", quietly = TRUE)) install.packages("ggplot2")
library(ggplot2)

## ===== Parametri =====
station_id <- "16239"                                          # Roma/Ciampino
year_use   <- as.POSIXlt(Sys.Date())$year + 1900 - 1           # ultimo anno completo
url_csv    <- sprintf("https://data.meteostat.net/daily/%d/%s.csv.gz", year_use, station_id)

## ===== Scarica su file temporaneo (BINARIO) =====
tmp <- tempfile(fileext = ".csv.gz")
utils::download.file(url_csv, destfile = tmp, mode = "wb", quiet = TRUE)

## ===== Leggi CSV compresso in "text mode" =====
con <- gzfile(tmp, open = "rt")
on.exit(try(close(con), silent = TRUE), add = TRUE)
dat <- utils::read.csv(con, stringsAsFactors = FALSE)

## ===== Costruisci la data a seconda dello schema =====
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

if (!("prcp" %in% names(dat))) {
  stop("Colonna 'prcp' assente. Trovate: ", paste(names(dat), collapse = ", "))
}

date <- make_date(dat)
prcp <- suppressWarnings(as.numeric(dat$prcp))

## ===== Pulisci e ordina =====
ok   <- !is.na(date) & !is.na(prcp)
date <- date[ok]; prcp <- prcp[ok]
ord  <- order(date)
date <- date[ord]; prcp <- prcp[ord]

## ===== Statistiche globali =====
mean_prcp   <- mean(prcp)
median_prcp <- median(prcp)

## ===== Tema e colori =====
nice_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title      = element_text(face = "bold", size = 16, margin = margin(b=6)),
    plot.subtitle   = element_text(color = "#555555", margin = margin(b=8)),
    plot.caption    = element_text(size = 9, color = "#777777"),
    panel.grid.minor= element_blank(),
    panel.grid.major= element_line(linewidth = 0.25, color = "#e7e7e7"),
    axis.title.x    = element_text(margin = margin(t=6)),
    axis.title.y    = element_text(margin = margin(r=6))
  )

col_mean   <- "#E41A1C"  # rosso = MEDIA
col_median <- "#1B9E77"  # verde = MEDIANA
col_hist_fill  <- "#7FB3D5"
col_hist_edge  <- "#2874A6"

## ===== Grafico 1 — Istogramma (solo linee, niente numeri) =====
p_hist <- ggplot(data.frame(prcp = prcp), aes(x = prcp)) +
  geom_histogram(bins = 40, fill = col_hist_fill, color = col_hist_edge, linewidth = 0.3) +
  geom_vline(xintercept = mean_prcp,   linetype = "dashed", linewidth = 1, color = col_mean) +
  geom_vline(xintercept = median_prcp, linewidth = 1, color = col_median) +
  labs(
    title = sprintf("Pioggia giornaliera — Roma/Ciampino, %d", year_use),
    subtitle = "Rossa tratteggiata = media | Verde = mediana (giorni secchi ⇒ mediana spesso 0)",
    x = "Precipitazione (mm/giorno)", y = "Frequenza",
    caption = "Fonte: Meteostat (bulk daily)"
  ) +
  nice_theme
print(p_hist)

## ===== Grafico 2 — Boxplot per mese (rombo = media, senza numeri) =====
mon_num <- as.integer(format(date, "%m"))
mon_lab <- format(date, "%b")  # "Gen", "Feb", ...
lvl     <- unique(mon_lab[order(mon_num)])
month_f <- factor(mon_lab, levels = lvl)

## Media per mese (base R)
means_by_month <- aggregate(prcp ~ month_f, FUN = mean)

## Tavolozza per i 12 mesi
pal12 <- c("#1b9e77","#d95f02","#7570b3","#e7298a","#66a61e","#e6ab02",
           "#a6761d","#666666","#1f78b4","#b2df8a","#fb9a99","#cab2d6")

base_df <- data.frame(month = month_f, prcp = prcp)

p_box <- ggplot(base_df, aes(x = month, y = prcp, fill = month)) +
  geom_boxplot(outlier.alpha = 0.5, width = 0.55, color = "#4F4F4F", linewidth = 0.3) +
  ## MEDIA per mese: rombo pieno (nessuna etichetta numerica)
  geom_point(data = means_by_month,
             aes(x = month_f, y = prcp),
             inherit.aes = FALSE,
             shape = 23, size = 3.6, stroke = 0.4, fill = col_mean, color = "#333333") +
  scale_fill_manual(values = pal12, guide = "none") +
  labs(
    title = sprintf("Pioggia giornaliera per mese — Roma/Ciampino, %d", year_use),
    subtitle = "Rombo rosso = MEDIA del mese | Linea nel box = MEDIANA del mese",
    x = NULL, y = "mm/giorno",
    caption = "Fonte: Meteostat (bulk daily)"
  ) +
  nice_theme
print(p_box)

## ===== (Opzionale) PNG per le slide =====
# ggsave(sprintf("roma_pioggia_hist_%d.png", year_use), p_hist, width = 9, height = 6, dpi = 300)
# ggsave(sprintf("roma_pioggia_box_%d.png",  year_use), p_box,  width = 9, height = 6, dpi = 300)





