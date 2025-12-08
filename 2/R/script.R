# ==========================================
# Pacchetti
# ==========================================
# install.packages(c("tidyverse", "lubridate", "viridis"))
library(tidyverse)
library(lubridate)
library(viridis)

# Tema grafico di default
theme_set(theme_minimal())

# ==========================================
# Lettura dati
# ==========================================
# Adatta questi nomi ai tuoi file reali
file_cuve_temp   <- "Cuveglio_temp.csv"
file_cuve_prcp   <- "Cuveglio_prcp.csv"
file_varese_prcp <- "Varese_prcp.csv"

# --- Temperatura Cuveglio ---
cuve_temp_raw <- read_csv(
  file_cuve_temp,
  na = "-999"   # trasforma -999 in NA
)

# Se le colonne sono (id, data-ora, media, min, max) rinomino così
if (ncol(cuve_temp_raw) >= 5) {
  names(cuve_temp_raw)[1:5] <- c(
    "id_sensore", "data_ora",
    "t_media", "t_min_oraria", "t_max_oraria"
  )
}

cuve_temp <- cuve_temp_raw %>%
  mutate(
    # Data in formato POSIXct (con ora solare fissa)
    Data  = as.POSIXct(
      data_ora,
      format = "%Y/%m/%d %H:%M",
      tz = "Etc/GMT-1"
    ),
    data  = as.Date(Data),
    anno  = year(data),
    mese  = month(data),
    yday  = yday(data)
  )

# --- Precipitazione Cuveglio ---
cuve_prcp_raw <- read_csv(
  file_cuve_prcp,
  na = "-999"
)

if (ncol(cuve_prcp_raw) >= 5) {
  names(cuve_prcp_raw)[1:5] <- c(
    "id_sensore", "data_ora",
    "p_giorno", "p_min_oraria", "p_max_oraria"
  )
}

cuve_prcp <- cuve_prcp_raw %>%
  mutate(
    Data  = as.POSIXct(
      data_ora,
      format = "%Y/%m/%d %H:%M",
      tz = "Etc/GMT-1"
    ),
    data  = as.Date(Data),
    anno  = year(data),
    mese  = month(data),
    yday  = yday(data)
  )

# --- Precipitazione Varese ---
varese_prcp_raw <- read_csv(
  file_varese_prcp,
  na = "-999"
)

if (ncol(varese_prcp_raw) >= 5) {
  names(varese_prcp_raw)[1:5] <- c(
    "id_sensore", "data_ora",
    "p_giorno", "p_min_oraria", "p_max_oraria"
  )
}

varese_prcp <- varese_prcp_raw %>%
  mutate(
    Data  = as.POSIXct(
      data_ora,
      format = "%Y/%m/%d %H:%M",
      tz = "Etc/GMT-1"
    ),
    data  = as.Date(Data),
    anno  = year(data),
    mese  = month(data),
    yday  = yday(data)
  )

# ==========================================
# Figure temperatura Cuveglio
# ==========================================

# 1) Serie giornaliera completa
p_cuve_temp_daily <- ggplot(cuve_temp, aes(x = data, y = t_media)) +
  geom_line(alpha = 0.6) +
  labs(
    x = "Data",
    y = "T media (°C)",
    title = "Temperatura media giornaliera - Cuveglio"
  )

ggsave("fig_cuve_temp_daily.pdf", p_cuve_temp_daily,
       width = 9, height = 4)

# 2) Media mensile
cuve_temp_mens <- cuve_temp %>%
  group_by(anno, mese) %>%
  summarise(
    t_med_mese = mean(t_media, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(
    data_mese = as.Date(paste(anno, mese, 15, sep = "-"))
  )

p_cuve_temp_monthly <- ggplot(cuve_temp_mens,
                              aes(x = data_mese, y = t_med_mese)) +
  geom_line() +
  labs(
    x = "Anno",
    y = "T media mensile (°C)",
    title = "Temperatura media mensile - Cuveglio"
  )

ggsave("fig_cuve_temp_monthly.pdf", p_cuve_temp_monthly,
       width = 9, height = 4)

# 3) Istogramma temperatura giornaliera
p_cuve_temp_hist <- ggplot(cuve_temp, aes(x = t_media)) +
  geom_histogram(bins = 40) +
  labs(
    x = "T media (°C)",
    y = "Frequenza (giorni)",
    title = "Distribuzione della temperatura media giornaliera - Cuveglio"
  )

ggsave("fig_cuve_temp_hist.pdf", p_cuve_temp_hist,
       width = 7, height = 4)

# 4) Boxplot della temperatura per mese
cuve_temp_mensile <- cuve_temp %>%
  mutate(
    mese_f = factor(
      mese,
      levels = 1:12,
      labels = c("Gen","Feb","Mar","Apr","Mag","Giu",
                 "Lug","Ago","Set","Ott","Nov","Dic")
    )
  )

p_cuve_temp_box_month <- ggplot(cuve_temp_mensile,
                                aes(x = mese_f, y = t_media)) +
  geom_boxplot(outlier.alpha = 0.3) +
  labs(
    x = "Mese",
    y = "T media giornaliera (°C)",
    title = "Distribuzione della T media per mese - Cuveglio"
  )

ggsave("fig_cuve_temp_box_month.pdf", p_cuve_temp_box_month,
       width = 7, height = 4)

# 5) Heatmap anno - giorno dell'anno (temperatura)
p_cuve_temp_heatmap <- ggplot(cuve_temp,
                              aes(x = yday, y = factor(anno),
                                  fill = t_media)) +
  geom_tile() +
  scale_fill_viridis(
    name = "T media (°C)",
    option = "C",
    na.value = "grey80"
  ) +
  labs(
    x = "Giorno dell'anno",
    y = "Anno",
    title = "Heatmap T media giornaliera - Cuveglio"
  )

ggsave("fig_cuve_temp_heatmap.pdf", p_cuve_temp_heatmap,
       width = 9, height = 5)

# ==========================================
# Figure precipitazione Cuveglio
# ==========================================

# 6) Serie giornaliera completa
p_cuve_prcp_daily <- ggplot(cuve_prcp, aes(x = data, y = p_giorno)) +
  geom_linerange(aes(ymin = 0, ymax = p_giorno), alpha = 0.5) +
  labs(
    x = "Data",
    y = "P giornaliera (mm)",
    title = "Precipitazione giornaliera - Cuveglio"
  )

ggsave("fig_cuve_prcp_daily.pdf", p_cuve_prcp_daily,
       width = 9, height = 4)

# 7) Totale mensile
cuve_prcp_mens <- cuve_prcp %>%
  group_by(anno, mese) %>%
  summarise(
    p_tot_mese = sum(p_giorno, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(data_mese = as.Date(paste(anno, mese, 15, sep = "-")))

p_cuve_prcp_monthly <- ggplot(cuve_prcp_mens,
                              aes(x = data_mese, y = p_tot_mese)) +
  geom_col() +
  labs(
    x = "Anno",
    y = "P mensile (mm)",
    title = "Precipitazione totale mensile - Cuveglio"
  )

ggsave("fig_cuve_prcp_monthly.pdf", p_cuve_prcp_monthly,
       width = 9, height = 4)

# 8) Totale annuo
cuve_prcp_ann <- cuve_prcp %>%
  group_by(anno) %>%
  summarise(
    p_tot_ann = sum(p_giorno, na.rm = TRUE),
    .groups = "drop"
  )

p_cuve_prcp_yearly <- ggplot(cuve_prcp_ann,
                             aes(x = anno, y = p_tot_ann)) +
  geom_col() +
  labs(
    x = "Anno",
    y = "P annua (mm)",
    title = "Precipitazione totale annua - Cuveglio"
  )

ggsave("fig_cuve_prcp_yearly.pdf", p_cuve_prcp_yearly,
       width = 9, height = 4)

# 9) Istogramma precipitazione giornaliera (solo giorni piovosi)
cuve_prcp_pioggia <- cuve_prcp %>%
  filter(p_giorno > 0)

p_cuve_prcp_hist <- ggplot(cuve_prcp_pioggia, aes(x = p_giorno)) +
  geom_histogram(bins = 40) +
  labs(
    x = "P giornaliera (mm) (giorni piovosi)",
    y = "Frequenza",
    title = "Distribuzione della precipitazione giornaliera - Cuveglio"
  )

ggsave("fig_cuve_prcp_hist.pdf", p_cuve_prcp_hist,
       width = 7, height = 4)

# 10) Boxplot P per mese (giorni piovosi)
cuve_prcp_pioggia_mese <- cuve_prcp_pioggia %>%
  mutate(
    mese_f = factor(
      mese,
      levels = 1:12,
      labels = c("Gen","Feb","Mar","Apr","Mag","Giu",
                 "Lug","Ago","Set","Ott","Nov","Dic")
    )
  )

p_cuve_prcp_box_month <- ggplot(cuve_prcp_pioggia_mese,
                                aes(x = mese_f, y = p_giorno)) +
  geom_boxplot(outlier.alpha = 0.3) +
  labs(
    x = "Mese",
    y = "P giornaliera (mm)",
    title = "Distribuzione P giornaliera per mese - Cuveglio"
  )

ggsave("fig_cuve_prcp_box_month.pdf", p_cuve_prcp_box_month,
       width = 7, height = 4)

# 11) Heatmap P giornaliera
p_cuve_prcp_heatmap <- ggplot(cuve_prcp,
                              aes(x = yday, y = factor(anno),
                                  fill = p_giorno)) +
  geom_tile() +
  scale_fill_viridis(
    name = "P (mm)",
    option = "B",
    na.value = "grey90"
  ) +
  labs(
    x = "Giorno dell'anno",
    y = "Anno",
    title = "Heatmap precipitazione giornaliera - Cuveglio"
  )

ggsave("fig_cuve_prcp_heatmap.pdf", p_cuve_prcp_heatmap,
       width = 9, height = 5)

# ==========================================
# Confronto Cuveglio vs Varese (precipitazione annua)
# ==========================================

cuve_ann <- cuve_prcp %>%
  group_by(anno) %>%
  summarise(p_tot_ann = sum(p_giorno, na.rm = TRUE),
            .groups = "drop") %>%
  mutate(stazione = "Cuveglio")

varese_ann <- varese_prcp %>%
  group_by(anno) %>%
  summarise(p_tot_ann = sum(p_giorno, na.rm = TRUE),
            .groups = "drop") %>%
  mutate(stazione = "Varese")

prcp_ann_both <- bind_rows(cuve_ann, varese_ann)

p_prcp_cuve_vs_varese_yearly <- ggplot(prcp_ann_both,
                                       aes(x = anno,
                                           y = p_tot_ann,
                                           fill = stazione)) +
  geom_col(position = "dodge") +
  labs(
    x = "Anno",
    y = "P annua (mm)",
    title = "Totale annuo di precipitazione: Cuveglio vs Varese",
    fill = "Stazione"
  )

ggsave("fig_prcp_cuve_vs_varese_yearly.pdf",
       p_prcp_cuve_vs_varese_yearly,
       width = 9, height = 4)

# ==========================================
# Fine script
# ==========================================
cat("Figure generate nella cartella corrente.\n")
