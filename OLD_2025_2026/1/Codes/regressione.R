## =========================
## Regressione lineare "base": tmax ~ tmin (Roma/Ciampino, ultimo anno completo)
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
tmax <- suppressWarnings(as.numeric(dat$tmax))  # °C
tmin <- suppressWarnings(as.numeric(dat$tmin))  # °C

## -- Dati puliti per la regressione (rimuovi NA, ordina per data) --
ok <- !is.na(date) & !is.na(tmax) & !is.na(tmin)
date <- date[ok]; tmax <- tmax[ok]; tmin <- tmin[ok]
ord  <- order(date)
date <- date[ord]; tmax <- tmax[ord]; tmin <- tmin[ord]

df <- data.frame(tmin = tmin, tmax = tmax)  # x, y

## -- Modello lineare: y = b0 + b1 * x --
fit <- lm(tmax ~ tmin, data = df)
b0  <- unname(coef(fit)[1])               # intercetta
b1  <- unname(coef(fit)[2])               # pendenza (Δy per +1°C in x)
R2  <- summary(fit)$r.squared

## -- Testo conEq & R^2 (formattato) --
eq_lab <- sprintf("y = %.2f + %.2f·x", b0, b1)
r2_lab <- sprintf("R^2 = %.2f", R2)

## -- Tema/Colori per presentazione --
nice_theme <- theme_minimal(base_size = 13) +
  theme(
    plot.title    = element_text(face = "bold", size = 16, margin = margin(b=6)),
    plot.subtitle = element_text(color = "#555555", margin = margin(b=8)),
    plot.caption  = element_text(size = 9, color = "#777777"),
    panel.grid.minor = element_blank(),
    panel.grid.major = element_line(linewidth = 0.25, color = "#e7e7e7")
  )
col_pts <- "#2E86AB"
col_lm  <- "#D35400"

## -- (Opzionale) una previsione "vicino ai dati": x0 = 20°C --
x0 <- 20
pred <- predict(fit, newdata = data.frame(tmin = x0), interval = "confidence")
yhat <- pred[1, "fit"]

## -- Grafico scatter + linea di tendenza + annotazioni slope/R^2 + esempio previsione --
p_reg <- ggplot(df, aes(x = tmin, y = tmax)) +
  geom_point(alpha = 0.6, size = 1.8, color = col_pts) +
  geom_smooth(method = "lm", se = TRUE, linewidth = 1, color = col_lm, fill = "#FAD7A0") +
  ## etichette in alto a sinistra
  annotate("label",
           x = min(df$tmin) + 0.04 * diff(range(df$tmin)),
           y = max(df$tmax) - 0.05 * diff(range(df$tmax)),
           label = paste(eq_lab, "\n", r2_lab),
           label.size = 0, size = 4.2, fill = "white", color = col_lm) +
  ## esempio previsione (x0=20°C): puntino + linee guida sottili
  geom_hline(yintercept = yhat, linetype = "dotted", linewidth = 0.6, color = "#7F8C8D") +
  geom_vline(xintercept = x0,   linetype = "dotted", linewidth = 0.6, color = "#7F8C8D") +
  geom_point(aes(x = x0, y = yhat), color = "#C0392B", size = 2.8) +
  labs(
    title    = sprintf("Linea di tendenza: Tmax ~ Tmin — Roma/Ciampino, %d", year_use),
    subtitle = "Pendenza = quanto cresce la Tmax se la Tmin aumenta di 1°C (in media). Ombra = IC 95% del fit.",
    x = "Temperatura minima (°C)", y = "Temperatura massima (°C)",
    caption = "Fonte: Meteostat (bulk daily)"
  ) +
  nice_theme

print(p_reg)

## -- Salva in PDF (vettoriale) --
out_dir <- "fig"
if (!dir.exists(out_dir)) dir.create(out_dir)
fn_pdf <- file.path(out_dir, sprintf("regressione_tmax_tmin_%d.pdf", year_use))

dev_fun <- if (capabilities("cairo")) grDevices::cairo_pdf else grDevices::pdf
ggsave(fn_pdf, plot = p_reg, width = 9, height = 6, units = "in", dpi = 300, device = dev_fun)

cat("Grafico PDF salvato in: ", normalizePath(fn_pdf), "\n")
