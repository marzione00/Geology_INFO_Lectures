# ============================================================
# Figure per LLN e CLT (distribuzione esponenziale: mu = 1, sigma = 1)
# ============================================================

set.seed(123)

# --- pacchetti ---
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
  library(tidyr)
  library(purrr)
})

# --- cartella output ---
out_dir <- "Codes/fig"
if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

# ============================================================
# 1) LEGGE DEI GRANDI NUMERI (LLN)
#    Esempio: Xi ~ Exp(1), mu = 1, sigma = 1
#    Mostriamo: media campionaria cumulativa e "imbuto" ± 2*sigma/sqrt(n)
# ============================================================

n_max <- 1000
x <- rexp(n_max, rate = 1)
running_mean <- cumsum(x) / seq_along(x)
mu <- 1
sigma <- 1

lln_df <- tibble(
  n = 1:n_max,
  running_mean = running_mean,
  lower = mu - 2 * sigma / sqrt(n),
  upper = mu + 2 * sigma / sqrt(n)
)

p_lln <- ggplot(lln_df, aes(n, running_mean)) +
  # imbuto teorico ±2*sd/sqrt(n)
  geom_ribbon(aes(ymin = lower, ymax = upper),
              alpha = 0.15) +
  # media vera
  geom_hline(yintercept = mu, linewidth = 0.7, linetype = "dashed") +
  # media cumulativa osservata
  geom_line(linewidth = 0.7) +
  labs(
    title = "Legge dei Grandi Numeri — convergenza della media",
    subtitle = "Esempio: Xi ~ Exp(1). La media campionaria si 'ancora' a quella vera.\nLa banda mostra ±2·σ/√n (riduzione dell'alea con n crescente).",
    x = "Dimensione cumulativa del campione (n)",
    y = "Media campionaria cumulativa"
  ) +
  theme_minimal(base_size = 12)

ggsave(file.path(out_dir, "lln_demo.pdf"), p_lln, width = 8, height = 5, device = cairo_pdf)

# ============================================================
# 2) TEOREMA DEL LIMITE CENTRALE (CLT)
#    Esempio: Xi ~ Exp(1), mu = 1, sigma = 1
#    Mostriamo: distribuzione di Z = sqrt(n) * (mean(X) - mu) / sigma
#    per n = 1, 5, 30. Confronto con la N(0,1).
# ============================================================

ns <- c(1, 5, 30)
m <- 5000  # replicazioni

sim_clt <- map_df(ns, function(n) {
  z <- replicate(m, {
    x <- rexp(n, 1)
    sqrt(n) * (mean(x) - mu) / sigma
  })
  tibble(n = factor(n, levels = ns),
         z = z)
})

# densità della N(0,1) per confronto
grid_z <- seq(-4, 4, length.out = 400)
normal_df <- tibble(z = grid_z, d = dnorm(grid_z))

p_clt <- ggplot(sim_clt, aes(z)) +
  geom_histogram(aes(y = after_stat(density)), bins = 50, alpha = 0.6, position = "identity") +
  geom_line(data = normal_df, aes(z, d), linewidth = 0.9) +
  geom_vline(xintercept = 0, linewidth = 0.5, linetype = "dotted") +
  facet_wrap(~ n, nrow = 1, labeller = label_both) +
  labs(
    title = "Teorema del Limite Centrale — medie standardizzate",
    subtitle = "Xi ~ Exp(1). Per n crescente, la distribuzione di Z ≈ N(0,1) anche se i dati grezzi non sono normali.",
    x = "Z = √n · (ȳ − μ) / σ",
    y = "Densità"
  ) +
  theme_minimal(base_size = 12)

ggsave(file.path(out_dir, "clt_demo.pdf"), p_clt, width = 10, height = 4.5, device = cairo_pdf)

# ------------------------------------------------------------
# Opzionale: salvataggi anche in PNG (per inserimenti rapidi)
# ------------------------------------------------------------
# ggsave(file.path(out_dir, "lln_demo.png"), p_lln, width = 8, height = 5, dpi = 300)
# ggsave(file.path(out_dir, "clt_demo.png"), p_clt, width = 10, height = 4.5, dpi = 300)
