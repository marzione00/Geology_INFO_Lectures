############################################################
# Script R per generare le figure delle sezioni:
# - Smoothing dei dati temporali
# - Serie temporali: concetti di base
#
# File prodotti:
#   fig_smooth_ma7_example.pdf
#   fig_ts_sintetica.pdf
#   fig_ts_annua.pdf
#
# Esegui questo script dalla stessa cartella del .tex
# (oppure modifica i percorsi in ggsave).
############################################################

# Carica i pacchetti necessari -----------------------------
library(dplyr)
library(ggplot2)
library(zoo)     # per rollmean

############################################################
# 1) ESEMPIO SMOOTHING: SERIE GIORNALIERA SINTETICA
############################################################

set.seed(123)

# 2 anni di dati giornalieri fittizi
giorni <- seq.Date(as.Date("2020-01-01"),
                   as.Date("2021-12-31"),
                   by = "day")
n <- length(giorni)

dati <- tibble(
  data = giorni,
  # trend lento crescente
  trend = seq(from = 10, to = 15, length.out = n),
  # stagionalita' annuale approssimativa
  stagione = 5 * sin(2 * pi * as.numeric(format(data, "%j")) / 365),
  # rumore casuale
  rumore = rnorm(n, mean = 0, sd = 2),
  valore = trend + stagione + rumore
)

# Media mobile a 7 giorni (centrata)
dati_smooth <- dati %>%
  mutate(
    ma7 = rollmean(valore,
                   k = 7,
                   fill = NA,
                   align = "center")
  )

# Grafico: dati grezzi + media mobile a 7 giorni
p_smooth <- ggplot(dati_smooth, aes(x = data)) +
  geom_line(aes(y = valore)) +
  geom_line(aes(y = ma7), linewidth = 1.1) +
  labs(x = "Data",
       y = "Valore",
       title = "Serie giornaliera sintetica",
       subtitle = "Dati grezzi e media mobile a 7 giorni")

# Salva figura per LaTeX
ggsave("fig_smooth_ma7_example.pdf",
       p_smooth,
       width = 8, height = 4.5)

############################################################
# 2) ESEMPIO SERIE TEMPORALE: DATI MENSILI SINTETICI
############################################################

set.seed(456)

mesi <- seq.Date(as.Date("2000-01-01"),
                 as.Date("2009-12-01"),
                 by = "month")
n_mesi <- length(mesi)

ts_dati <- tibble(
  data = mesi,
  # trend lineare lento
  trend = seq(from = 50, to = 70, length.out = n_mesi),
  # stagionalita' annuale
  stag = 10 * sin(2 * pi * as.numeric(format(data, "%m")) / 12),
  # rumore casuale
  rumore = rnorm(n_mesi, mean = 0, sd = 3),
  valore = trend + stag + rumore
)

# Grafico serie mensile
p_ts <- ggplot(ts_dati, aes(x = data, y = valore)) +
  geom_line() +
  labs(x = "Data",
       y = "Valore",
       title = "Serie temporale sintetica",
       subtitle = "Trend + stagionalita' + rumore")

ggsave("fig_ts_sintetica.pdf",
       p_ts,
       width = 8, height = 4.5)

############################################################
# 3) AGGREGAZIONE A SERIE ANNUALE
############################################################

ts_annuo <- ts_dati %>%
  mutate(anno = as.integer(format(data, "%Y"))) %>%
  group_by(anno) %>%
  summarise(
    val_medio = mean(valore, na.rm = TRUE),
    .groups   = "drop"
  )

p_ts_annuo <- ggplot(ts_annuo,
                     aes(x = anno, y = val_medio)) +
  geom_line() +
  geom_point() +
  labs(x = "Anno",
       y = "Valore medio",
       title = "Serie annuale sintetica")

ggsave("fig_ts_annua.pdf",
       p_ts_annuo,
       width = 7, height = 4)
