# Pacchetti necessari
# install.packages(c("dplyr", "ggplot2", "lubridate"))
library(dplyr)
library(ggplot2)
library(lubridate)

set.seed(123)

## ==================================================
## 1) SERIE DI TEMPERATURA (GIORNALIERA SINTETICA)
## ==================================================

# 20 anni di dati giornalieri
date_seq <- seq(as.Date("2000-01-01"), as.Date("2019-12-31"), by = "day")
n <- length(date_seq)
doy <- yday(date_seq)

# Componente stagionale (picco in estate), trend e rumore
seasonal_t <- 10 + 10 * sin(2 * pi * (doy - 30) / 365)   # °C
trend_t    <- 0.02 * (year(date_seq) - 2000)             # +0.02 °C/anno
noise_t    <- rnorm(n, mean = 0, sd = 2)

tmean <- seasonal_t + trend_t + noise_t

temp_df <- data.frame(
  date  = date_seq,
  tmean = tmean
)

# Climatologia giornaliera (media su 20 anni per ogni giorno dell'anno)
temp_clim <- temp_df %>%
  mutate(doy = yday(date)) %>%
  group_by(doy) %>%
  summarise(
    tmean_clim = mean(tmean, na.rm = TRUE),
    .groups = "drop"
  )

# Anomalie giornaliere
temp_anom <- temp_df %>%
  mutate(doy = yday(date)) %>%
  left_join(temp_clim, by = "doy") %>%
  mutate(t_anom = tmean - tmean_clim)

# Scegliamo un anno da visualizzare per non affollare la slide
anno_plot <- 2015

temp_year <- temp_df %>%
  filter(year(date) == anno_plot)

temp_anom_year <- temp_anom %>%
  filter(year(date) == anno_plot)

# Figura 1: temperatura giornaliera
p_temp_serie <- ggplot(temp_year, aes(x = date, y = tmean)) +
  geom_line() +
  labs(
    x = "Data",
    y = "Temperatura media (°C)",
    title = paste("Temperatura giornaliera simulata -", anno_plot)
  )

ggsave("fig_temp_serie.pdf", p_temp_serie, width = 7, height = 4)

# Figura 2: anomalie giornaliere destagionalizzate
p_temp_anom <- ggplot(temp_anom_year, aes(x = date, y = t_anom)) +
  geom_hline(yintercept = 0) +
  geom_line() +
  labs(
    x = "Data",
    y = "Anomalia (°C)",
    title = paste("Anomalie giornaliere di temperatura -", anno_plot)
  )

ggsave("fig_temp_anom.pdf", p_temp_anom, width = 7, height = 4)

## ==================================================
## 2) SERIE DI PORTATA (MENSILE SINTETICA) + STL
## ==================================================

# 30 anni di dati mensili
date_month <- seq(as.Date("1990-01-01"), as.Date("2019-12-01"), by = "month")
nm <- length(date_month)
month_num <- month(date_month)
year_num  <- year(date_month)

# Stagionalità: portata maggiore in inverno/primavera
seasonal_q <- 50 + 30 * sin(2 * pi * (month_num - 2) / 12)  # m3/s
trend_q    <- 0.3 * (year_num - 1990)                       # trend lento
noise_q    <- rnorm(nm, mean = 0, sd = 10)

q_mean <- pmax(seasonal_q + trend_q + noise_q, 0)  # niente portate negative

flow_monthly <- data.frame(
  ym    = date_month,
  year  = year_num,
  month = month_num,
  q_mean = q_mean
)

# Figura 3: serie mensile originale
p_flow_serie_mensile <- ggplot(flow_monthly, aes(x = ym, y = q_mean)) +
  geom_line() +
  labs(
    x = "Anno",
    y = "Portata media mensile (m³/s)",
    title = "Portata media mensile (serie sintetica)"
  )

ggsave("fig_flow_serie_mensile.pdf", p_flow_serie_mensile, width = 7, height = 4)

# Oggetto ts per STL (frequenza 12 = mensile)
start_year  <- min(flow_monthly$year)
start_month <- min(flow_monthly$month[flow_monthly$year == start_year])

flow_ts <- ts(
  flow_monthly$q_mean,
  start     = c(start_year, start_month),
  frequency = 12
)

flow_stl <- stl(flow_ts, s.window = "periodic")

# Serie destagionalizzata = serie - componente stagionale
flow_deseason <- flow_ts - flow_stl$time.series[, "seasonal"]

flow_dest_df <- data.frame(
  ym     = flow_monthly$ym,
  q_orig = as.numeric(flow_ts),
  q_dest = as.numeric(flow_deseason)
)

# Figura 4: portata originale vs destagionalizzata
p_flow_destag <- ggplot(flow_dest_df, aes(x = ym)) +
  geom_line(aes(y = q_orig)) +
  geom_line(aes(y = q_dest), linetype = "dashed") +
  labs(
    x = "Anno",
    y = "Portata media mensile (m³/s)",
    title = "Portata originale e destagionalizzata (serie sintetica)"
  )

ggsave("fig_flow_destag.pdf", p_flow_destag, width = 7, height = 4)

## ==================================================
## 3) REGRESSIONE ARMONICA PER IL CICLO STAGIONALE
## ==================================================

# Usiamo la stessa serie mensile di portata
flow_reg <- flow_monthly %>%
  mutate(
    t = (year - min(year)) * 12 + (month - 1)  # indice temporale mensile
  )

# Modello armonico di base: costante + sin + cos a periodo 12 mesi
mod_harm <- lm(q_mean ~ sin(2 * pi * t / 12) + cos(2 * pi * t / 12),
               data = flow_reg)

# Costruiamo il profilo stagionale medio su 12 mesi "tipici"
month_grid <- data.frame(
  month = 1:12,
  t = 1:12  # bastano 12 valori, il periodo è 12
)

month_grid$pred <- predict(mod_harm, newdata = month_grid)

# Figura 5: ciclo stagionale mensile stimato
p_reg_seasonal <- ggplot(month_grid, aes(x = month, y = pred)) +
  geom_line() +
  geom_point() +
  scale_x_continuous(breaks = 1:12) +
  labs(
    x = "Mese",
    y = "Portata media stimata (m³/s)",
    title = "Ciclo stagionale mensile stimato (modello armonico)"
  )

ggsave("fig_reg_seasonal.pdf", p_reg_seasonal, width = 6, height = 4)



