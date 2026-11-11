# Script R per generare le figure della lezione su
# stazionarieta', ARIMA e VAR
#
# Salvare questo file nella stessa cartella del .tex,
# eseguire in R e compilare poi le slide con LaTeX.
#
# Assicurarsi di avere i pacchetti:
# install.packages(c("ggplot2", "tseries", "vars", "tidyr", "dplyr"))

set.seed(1234)

library(ggplot2)
library(tseries)
library(vars)
library(tidyr)
library(dplyr)

# ============================
# 1) Stazionarieta': AR(1) vs Random Walk
# ============================

n <- 200
e <- rnorm(n, mean = 0, sd = 1)

ar1 <- numeric(n)
rw  <- numeric(n)

for (t in 2:n) {
  ar1[t] <- 0.6 * ar1[t - 1] + e[t]      # AR(1) stazionario
  rw[t]  <- rw[t - 1] + e[t]             # random walk (non stazionario)
}

df_staz <- data.frame(
  t = 1:n,
  AR1 = ar1,
  RandomWalk = rw
)

# Serie nel tempo
df_staz_long <- df_staz |>
  pivot_longer(cols = c("AR1", "RandomWalk"),
               names_to = "Serie",
               values_to = "Valore")

p_staz_series <- ggplot(df_staz_long,
                        aes(x = t, y = Valore, colour = Serie)) +
  geom_line(linewidth = 0.7) +
  labs(
    x = "Tempo",
    y = "Valore",
    title = "Serie stazionaria (AR(1)) e random walk"
  ) +
  theme_minimal()

ggsave("fig_staz_series.pdf", p_staz_series,
       width = 7, height = 4.5)

# ACF a confronto
acf_ar1 <- acf(ar1, plot = FALSE)
acf_rw  <- acf(rw,  plot = FALSE)

df_acf_ar1 <- data.frame(
  lag = as.numeric(acf_ar1$lag),
  acf = as.numeric(acf_ar1$acf),
  Serie = "AR1"
)

df_acf_rw <- data.frame(
  lag = as.numeric(acf_rw$lag),
  acf = as.numeric(acf_rw$acf),
  Serie = "RandomWalk"
)

df_acf <- bind_rows(df_acf_ar1, df_acf_rw)

p_staz_acf <- ggplot(df_acf |> dplyr::filter(lag > 0),
                     aes(x = lag, y = acf, colour = Serie)) +
  geom_line(linewidth = 0.7) +
  geom_hline(yintercept = 0) +
  labs(
    x = "Lag",
    y = "Autocorrelazione",
    title = "ACF di AR(1) stazionaria e random walk"
  ) +
  theme_minimal()

ggsave("fig_staz_acf.pdf", p_staz_acf,
       width = 7, height = 4.5)

# Test ADF e KPSS
adf_ar1   <- adf.test(ar1)
adf_rw    <- adf.test(rw)
kpss_ar1  <- kpss.test(ar1, null = "Level")
kpss_rw   <- kpss.test(rw,  null = "Level")

df_tests <- data.frame(
  Serie = c("AR1", "AR1", "RandomWalk", "RandomWalk"),
  Test  = c("ADF", "KPSS", "ADF", "KPSS"),
  p_value = c(adf_ar1$p.value,
              kpss_ar1$p.value,
              adf_rw$p.value,
              kpss_rw$p.value)
)

p_tests <- ggplot(df_tests,
                  aes(x = Test, y = p_value, fill = Serie)) +
  geom_col(position = "dodge") +
  geom_hline(yintercept = 0.05, linetype = "dashed") +
  labs(
    x = "Test",
    y = "p-value",
    title = "p-value dei test ADF e KPSS"
  ) +
  theme_minimal()

ggsave("fig_staz_tests.pdf", p_tests,
       width = 7, height = 4.5)

# ============================
# 2) Esempio ARIMA(1,1,0) su serie con trend
# ============================

n2 <- 240             # 20 anni mensili
t2 <- 1:n2
trend <- seq(from = 0, to = 5, length.out = n2)
noise <- rnorm(n2, sd = 0.8)

y <- trend + noise
ts_y <- ts(y, frequency = 12)

# Grafico serie
df_y <- data.frame(
  t = t2,
  y = as.numeric(ts_y)
)

p_arima_series <- ggplot(df_y, aes(x = t, y = y)) +
  geom_line(linewidth = 0.7) +
  labs(
    x = "Tempo (mesi)",
    y = "Valore",
    title = "Serie con trend (esempio per ARIMA)"
  ) +
  theme_minimal()

ggsave("fig_arima_series.pdf", p_arima_series,
       width = 7, height = 4.5)

# Modello ARIMA(1,1,0)
mod_arima <- arima(ts_y, order = c(1, 1, 0))

# Residui
res_arima <- residuals(mod_arima)
acf_res   <- acf(res_arima, plot = FALSE)

df_res <- data.frame(
  t = 1:length(res_arima),
  res = as.numeric(res_arima)
)

df_acf_res <- data.frame(
  lag = as.numeric(acf_res$lag),
  acf = as.numeric(acf_res$acf)
)

p_res_acf <- ggplot(df_acf_res |> dplyr::filter(lag > 0),
                    aes(x = lag, y = acf)) +
  geom_col(width = 0.4) +
  geom_hline(yintercept = 0) +
  labs(
    x = "Lag",
    y = "Autocorrelazione",
    title = "ACF dei residui ARIMA(1,1,0)"
  ) +
  theme_minimal()

ggsave("fig_arima_resid.pdf", p_res_acf,
       width = 7, height = 4.5)

# Forecast
fc_arima <- predict(mod_arima, n.ahead = 36)

t_future <- max(t2) + 1:36

df_fc <- data.frame(
  t     = c(t2, t_future),
  tipo  = c(rep("Osservato", length(t2)), rep("Previsto", length(t_future))),
  val   = c(as.numeric(ts_y), as.numeric(fc_arima$pred)),
  lower = c(rep(NA_real_, length(t2)),
            as.numeric(fc_arima$pred - 2 * fc_arima$se)),
  upper = c(rep(NA_real_, length(t2)),
            as.numeric(fc_arima$pred + 2 * fc_arima$se))
)

p_fc <- ggplot() +
  geom_line(data = df_fc |> dplyr::filter(tipo == "Osservato"),
            aes(x = t, y = val),
            colour = "grey40") +
  geom_line(data = df_fc |> dplyr::filter(tipo == "Previsto"),
            aes(x = t, y = val),
            linetype = "dashed") +
  geom_ribbon(data = df_fc |> dplyr::filter(tipo == "Previsto"),
              aes(x = t, ymin = lower, ymax = upper),
              alpha = 0.2) +
  labs(
    x = "Tempo (mesi)",
    y = "Valore",
    title = "Previsioni ARIMA(1,1,0) a 36 mesi"
  ) +
  theme_minimal()

ggsave("fig_arima_forecast.pdf", p_fc,
       width = 7, height = 4.5)

# ============================
# 3) VAR e Granger
# ============================

# 3.1 VAR con X che influenza Y
n3 <- 200
X <- numeric(n3)
Y <- numeric(n3)

for (t in 2:n3) {
  e1 <- rnorm(1)
  e2 <- rnorm(1)
  X[t] <- 0.6 * X[t - 1] + e1
  Y[t] <- 0.5 * Y[t - 1] + 0.4 * X[t - 1] + e2
}

df_var <- data.frame(
  t = 1:n3,
  X = X,
  Y = Y
)

df_var_long <- df_var |>
  pivot_longer(cols = c("X", "Y"),
               names_to = "Serie",
               values_to = "Valore")

p_var_series <- ggplot(df_var_long,
                       aes(x = t, y = Valore, colour = Serie)) +
  geom_line(linewidth = 0.7) +
  labs(
    x = "Tempo",
    y = "Valore",
    title = "Serie simulate per un VAR(1)"
  ) +
  theme_minimal()

ggsave("fig_var_series.pdf", p_var_series,
       width = 7, height = 4.5)

ts_var <- ts(df_var[, c("X", "Y")])

mod_var1 <- VAR(ts_var, p = 1, type = "const")
fc_var   <- predict(mod_var1, n.ahead = 10)

t_future_var <- max(df_var$t) + 1:10

fc_X <- fc_var$fcst$X
fc_Y <- fc_var$fcst$Y

df_fc_var <- data.frame(
  t      = c(t_future_var, t_future_var),
  Serie  = c(rep("X", length(t_future_var)),
             rep("Y", length(t_future_var))),
  pred   = c(fc_X[, "fcst"], fc_Y[, "fcst"]),
  lower  = c(fc_X[, "lower"], fc_Y[, "lower"]),
  upper  = c(fc_X[, "upper"], fc_Y[, "upper"])
)

p_var_fc <- ggplot() +
  geom_line(data = df_var_long,
            aes(x = t, y = Valore, colour = Serie),
            alpha = 0.7) +
  geom_line(data = df_fc_var,
            aes(x = t, y = pred, colour = Serie),
            linetype = "dashed") +
  geom_ribbon(data = df_fc_var,
              aes(x = t, ymin = lower, ymax = upper, fill = Serie),
              alpha = 0.15) +
  labs(
    x = "Tempo",
    y = "Valore",
    title = "Previsioni a 10 passi con VAR(1)"
  ) +
  theme_minimal()

ggsave("fig_var_forecast.pdf", p_var_fc,
       width = 7, height = 4.5)

# 3.2 Granger: caso con causalita' X -> Y (scatter plot)
df_granger_yes <- data.frame(
  X_lag = X[-n3],
  Y_t   = Y[-1]
)

p_granger_yes <- ggplot(df_granger_yes,
                        aes(x = X_lag, y = Y_t)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.8) +
  labs(
    x = "X(t-1)",
    y = "Y(t)",
    title = "Caso con X che Granger-causa Y"
  ) +
  theme_minimal()

ggsave("fig_granger_yes.pdf", p_granger_yes,
       width = 7, height = 4.5)

# 3.3 Granger: caso senza causalita' (serie indipendenti)
X2 <- numeric(n3)
Y2 <- numeric(n3)

for (t in 2:n3) {
  e1 <- rnorm(1)
  e2 <- rnorm(1)
  X2[t] <- 0.6 * X2[t - 1] + e1
  Y2[t] <- 0.5 * Y2[t - 1] + e2
}

df_granger_no <- data.frame(
  X_lag = X2[-n3],
  Y_t   = Y2[-1]
)

p_granger_no <- ggplot(df_granger_no,
                       aes(x = X_lag, y = Y_t)) +
  geom_point(alpha = 0.5) +
  labs(
    x = "X(t-1)",
    y = "Y(t)",
    title = "Caso senza causalita' di Granger"
  ) +
  theme_minimal()

ggsave("fig_granger_no.pdf", p_granger_no,
       width = 7, height = 4.5)

# Fine script
