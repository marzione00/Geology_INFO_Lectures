#!/usr/bin/env Rscript

# ============================================================
# make_figures_presentazione.R
# Genera le figure (cartella fig/) per le slide beamer
# Dataset: morfometria fossile + microsonda elettronica
# ============================================================

# --- Pacchetti ---
needed <- c("readxl","ggplot2","gridExtra","factoextra","ggrepel")
to_install <- needed[!sapply(needed, requireNamespace, quietly = TRUE)]
if (length(to_install) > 0) {
  message("Pacchetti mancanti: ", paste(to_install, collapse=", "))
  message("Installali con: install.packages(c(", paste(sprintf('"%s"', to_install), collapse=", "), "))")
}

library(readxl)
library(ggplot2)
library(gridExtra)
library(factoextra)
library(ggrepel)

# --- Utility ---
clean_colnames <- function(nms) {
  nms <- trimws(nms)
  nms <- gsub("[^A-Za-z0-9]+", "_", nms)
  nms <- gsub("^_|_$", "", nms)
  nms <- make.names(nms, unique = TRUE)
  nms <- tolower(nms)
  return(nms)
}

to_numeric_safe <- function(x) {
  x <- as.character(x)
  x <- gsub(",", ".", x)
  # In R NON esiste l'escape \s: usiamo POSIX [[:space:]] per gli spazi
  x <- gsub("<|>|[[:space:]]", "", x)
  suppressWarnings(as.numeric(x))
}

dir.create("fig", showWarnings = FALSE)

base_theme <- theme_bw(base_size = 16) +
  theme(
    legend.position = "bottom",
    plot.title = element_text(face = "bold")
  )

# ============================================================
# 1) MORFOMETRIA
# ============================================================
morf <- read_excel("dati morfometrici fossili.xlsx", sheet = 1)
morf <- as.data.frame(morf)
names(morf) <- clean_colnames(names(morf))

col_sample <- grep("sample", names(morf), value = TRUE)
col_total  <- grep("total",  names(morf), value = TRUE)
col_inner  <- grep("inner",  names(morf), value = TRUE)
col_diap   <- grep("diaphragm", names(morf), value = TRUE)
col_spiky  <- grep("spiky",  names(morf), value = TRUE)
col_round  <- grep("rounded",names(morf), value = TRUE)

morf2 <- morf[, c(col_sample, col_total, col_inner, col_diap, col_spiky, col_round)]
names(morf2) <- c("sample","total_diam_um","inner_diam_um","diaphragm_um","spiky_mark","rounded_mark")

morf2$morphotype <- ifelse(!is.na(morf2$spiky_mark), "Spiky",
                           ifelse(!is.na(morf2$rounded_mark), "Rounded", NA))
morf2$spiky_mark <- NULL
morf2$rounded_mark <- NULL

morf2$wall_thickness_um <- (morf2$total_diam_um - morf2$inner_diam_um)/2
morf2$inner_total <- morf2$inner_diam_um / morf2$total_diam_um

sample_lower <- tolower(morf2$sample)
morf2$level <- suppressWarnings(as.integer(sub(".*slt_([0-9]+).*", "\\1", sample_lower)))
morf2$morphotype <- factor(morf2$morphotype, levels = c("Spiky","Rounded"))

# --- Figure morfometria ---
p <- ggplot(morf2, aes(x = total_diam_um)) +
  geom_histogram(bins = 30) +
  labs(title = "Diametro totale: distribuzione", x = "Diametro totale (μm)", y = "Conteggi") +
  base_theme
ggsave("fig/morf_hist_total.pdf", p, width = 10, height = 6)

p <- ggplot(subset(morf2, !is.na(morphotype)), aes(x = total_diam_um, color = morphotype)) +
  geom_density(linewidth = 1) +
  labs(title = "Diametro totale: densità per morfotipo", x = "Diametro totale (μm)", y = "Densità") +
  base_theme
ggsave("fig/morf_density_total_morph.pdf", p, width = 10, height = 6)

p <- ggplot(subset(morf2, !is.na(morphotype)), aes(x = morphotype, y = total_diam_um, fill = morphotype)) +
  geom_boxplot(outlier.alpha = 0.4) +
  labs(title = "Diametro totale per morfotipo", x = "Morfotipo", y = "Diametro totale (μm)") +
  base_theme + theme(legend.position = "none")
ggsave("fig/morf_box_total_morph.pdf", p, width = 9, height = 6)

p <- ggplot(subset(morf2, !is.na(morphotype)), aes(x = total_diam_um, y = inner_diam_um, color = morphotype)) +
  geom_point(alpha = 0.85) +
  labs(title = "Relazione: diametro interno vs totale", x = "Diametro totale (μm)", y = "Diametro interno (μm)") +
  base_theme
ggsave("fig/morf_scatter_inner_total.pdf", p, width = 9, height = 6)

# % Spiky per livello
tab <- table(morf2$level, morf2$morphotype)
if (!is.null(dim(tab)) && all(c("Spiky","Rounded") %in% colnames(tab))) {
  spiky_pct <- 100 * tab[, "Spiky"] / rowSums(tab)
  df_pct <- data.frame(level = as.numeric(rownames(tab)), spiky_pct = as.numeric(spiky_pct))
  df_pct <- df_pct[order(df_pct$level), ]

  p <- ggplot(df_pct, aes(x = level, y = spiky_pct)) +
    geom_line() + geom_point() +
    labs(title = "% Spiky per livello SLT", x = "Livello SLT", y = "% Spiky") +
    base_theme
  ggsave("fig/morf_spiky_pct_level.pdf", p, width = 9, height = 6)
}

# Regressione lineare e logit
df_lm <- subset(morf2, !is.na(level) & !is.na(total_diam_um))
if (nrow(df_lm) > 5) {
  p <- ggplot(df_lm, aes(x = level, y = total_diam_um)) +
    geom_point(alpha = 0.8) +
    geom_smooth(method = "lm", se = FALSE) +
    labs(title = "Regressione lineare: diametro totale vs livello", x = "Livello SLT", y = "Diametro totale (μm)") +
    base_theme
  ggsave("fig/morf_lm_total_level.pdf", p, width = 9, height = 6)

  df_log <- subset(morf2, !is.na(level) & !is.na(morphotype))
  df_log$is_spiky <- ifelse(df_log$morphotype == "Spiky", 1, 0)
  if (length(unique(df_log$is_spiky)) == 2) {
    modg <- glm(is_spiky ~ level, data = df_log, family = binomial)
    grid <- data.frame(level = seq(min(df_log$level, na.rm=TRUE), max(df_log$level, na.rm=TRUE), length.out = 200))
    grid$p <- predict(modg, newdata = grid, type = "response")

    p <- ggplot(df_log, aes(x = level, y = is_spiky)) +
      geom_jitter(height = 0.05, width = 0.1, alpha = 0.5) +
      geom_line(data = grid, aes(x = level, y = p), linewidth = 1) +
      labs(title = "Modello logistico: P(Spiky) vs livello", x = "Livello SLT", y = "Probabilità / risposta (0-1)") +
      base_theme
    ggsave("fig/morf_logit_spiky_level.pdf", p, width = 9, height = 6)
  }
}

# Tabella riassuntiva automatica (Notebook 05)
summary_numeric <- function(x) {
  x <- as.numeric(x)
  c(
    n = sum(!is.na(x)),
    mean = mean(x, na.rm = TRUE),
    sd = sd(x, na.rm = TRUE),
    min = min(x, na.rm = TRUE),
    max = max(x, na.rm = TRUE)
  )
}
morf_num <- morf2[, c("total_diam_um","inner_diam_um","diaphragm_um","wall_thickness_um","inner_total")]
morf_sum <- t(sapply(morf_num, summary_numeric))
morf_sum <- round(morf_sum, 3)
tbl <- tableGrob(as.data.frame(morf_sum), rows = rownames(morf_sum))
ggsave("fig/morf_summary_table.pdf", tbl, width = 10, height = 6)

# ============================================================
# 2) MICROSONDA
# ============================================================
micro <- read_excel("traverse_microsonda.xlsx", sheet = 1)
micro <- as.data.frame(micro)
names(micro) <- clean_colnames(names(micro))

num_cols <- c("mgo","feo","sio2","al2o3","cr2o3","cao","nio","na2o","k2o","tio2","mno","total")
num_cols <- num_cols[num_cols %in% names(micro)]
for (cn in num_cols) micro[[cn]] <- to_numeric_safe(micro[[cn]])

micro$total_flag <- ifelse(micro$total < 97, "LOW",
                           ifelse(micro$total > 101, "HIGH", "OK"))
micro$total_flag <- factor(micro$total_flag, levels = c("OK","LOW","HIGH"))

micro$mol_mg <- micro$mgo / 40.304
micro$mol_fe <- micro$feo / 71.844
micro$mg_number <- micro$mol_mg / (micro$mol_mg + micro$mol_fe)

phase <- rep("other", nrow(micro))
phase[micro$sio2 < 10 & micro$cr2o3 > 5] <- "spl"
phase[micro$mgo > 40 & micro$sio2 < 47] <- "ol"
phase[micro$cao > 15]                  <- "cpx"
phase[micro$cao < 5 & micro$sio2 > 50] <- "opx"
micro$phase <- factor(phase)

micro$line <- suppressWarnings(as.integer(sub(".*line[[:space:]]*([0-9]+).*", "\\1", tolower(micro$comment))))
micro <- micro[order(micro$line), ]

# --- Figure microsonda ---
p <- ggplot(micro, aes(x = total, fill = total_flag)) +
  geom_histogram(bins = 30, alpha = 0.8) +
  labs(title = "Totale (wt%): distribuzione e flag QC", x = "Totale (wt%)", y = "Conteggi") +
  base_theme
ggsave("fig/micro_total_hist_flag.pdf", p, width = 10, height = 6)

p <- ggplot(micro, aes(x = mg_number, fill = total_flag)) +
  geom_histogram(bins = 30, alpha = 0.8) +
  labs(title = "Mg#: distribuzione per flag QC", x = "Mg#", y = "Conteggi") +
  base_theme
ggsave("fig/micro_mg_hist_flag.pdf", p, width = 10, height = 6)

p <- ggplot(micro, aes(x = sio2, y = mgo, color = phase, shape = total_flag)) +
  geom_point(alpha = 0.85) +
  labs(title = "MgO vs SiO2 (fase + QC)", x = "SiO2 (wt%)", y = "MgO (wt%)") +
  base_theme
ggsave("fig/micro_scatter_mgo_sio2_phase_qc.pdf", p, width = 10, height = 6)

p <- ggplot(subset(micro, total_flag == "OK"),
            aes(x = al2o3, y = cr2o3, color = phase)) +
  geom_point(alpha = 0.85) +
  labs(title = "Cr2O3 vs Al2O3 (solo Total OK)", x = "Al2O3 (wt%)", y = "Cr2O3 (wt%)") +
  base_theme
ggsave("fig/micro_scatter_al_cr_phase.pdf", p, width = 10, height = 6)

p <- ggplot(micro, aes(x = phase, y = mg_number, fill = phase)) +
  geom_boxplot(outlier.alpha = 0.4) +
  labs(title = "Mg# per fase (classificazione didattica)", x = "Fase", y = "Mg#") +
  base_theme + theme(legend.position = "none")
ggsave("fig/micro_box_mg_phase.pdf", p, width = 10, height = 6)

micro_ok <- subset(micro, total_flag == "OK" & !is.na(line) & !is.na(mg_number))
p <- ggplot(micro_ok, aes(x = line, y = mg_number)) +
  geom_point(alpha = 0.8) +
  geom_line(alpha = 0.5) +
  labs(title = "Profilo Mg# lungo traversa (solo Total OK)", x = "Line", y = "Mg#") +
  base_theme
ggsave("fig/micro_profile_mg_line.pdf", p, width = 10, height = 6)

p <- ggplot(subset(micro, total_flag == "OK" & !is.na(line)),
            aes(x = line, y = sio2)) +
  geom_point(alpha = 0.8) +
  geom_line(alpha = 0.5) +
  labs(title = "Profilo SiO2 lungo traversa (solo Total OK)", x = "Line", y = "SiO2 (wt%)") +
  base_theme
ggsave("fig/micro_profile_sio2_line.pdf", p, width = 10, height = 6)

p <- ggplot(micro, aes(x = sio2, y = mgo, color = phase, shape = total_flag)) +
  geom_point(alpha = 0.85) +
  labs(title = "Sintesi: MgO vs SiO2 (fase + QC)", x = "SiO2 (wt%)", y = "MgO (wt%)") +
  base_theme
ggsave("fig/micro_synthesis_scatter.pdf", p, width = 10, height = 6)

# ============================================================
# 3) PCA (Notebook 06)
# ============================================================
X <- morf2[, c("total_diam_um","inner_diam_um","diaphragm_um","wall_thickness_um","inner_total")]
X <- X[complete.cases(X), ]
grp <- morf2$morphotype[complete.cases(morf2[, c("total_diam_um","inner_diam_um","diaphragm_um","wall_thickness_um","inner_total")])]

pca <- prcomp(X, center = TRUE, scale. = TRUE)

p <- fviz_eig(pca, addlabels = TRUE) + labs(title = "PCA: varianza spiegata")
ggsave("fig/pca_scree.pdf", p, width = 10, height = 6)

p <- fviz_pca_ind(pca, geom = "point",
                  habillage = grp,
                  addEllipses = TRUE, ellipse.level = 0.95,
                  label = "none") +
  labs(title = "PCA: individui (scores)")
ggsave("fig/pca_ind.pdf", p, width = 10, height = 6)

p <- fviz_pca_var(pca, repel = TRUE) + labs(title = "PCA: variabili (loadings)")
ggsave("fig/pca_var.pdf", p, width = 10, height = 6)

p <- fviz_pca_biplot(pca, habillage = grp, label = "var", repel = TRUE) +
  labs(title = "PCA: biplot")
ggsave("fig/pca_biplot.pdf", p, width = 10, height = 6)

# ============================================================
# 4) CLUSTERING (Notebook 07)
# ============================================================
X_scaled <- scale(X)

set.seed(1)
p <- fviz_nbclust(X_scaled, kmeans, method = "wss") + labs(title = "Scelta di k (WSS)")
ggsave("fig/clust_wss.pdf", p, width = 10, height = 6)

set.seed(1)
km2 <- kmeans(X_scaled, centers = 2, nstart = 25)
p <- fviz_cluster(km2, data = X_scaled, geom = "point", show.clust.cent = TRUE) +
  labs(title = "K-means (k=2): cluster")
ggsave("fig/clust_kmeans.pdf", p, width = 10, height = 6)

d <- dist(X_scaled)
hc <- hclust(d, method = "ward.D2")
p <- fviz_dend(hc, k = 2, rect = TRUE, show_labels = FALSE) +
  labs(title = "Dendrogramma (Ward) con k=2")
ggsave("fig/clust_dend.pdf", p, width = 10, height = 6)

micro_ok2 <- subset(micro, total_flag == "OK")
Xc <- micro_ok2[, c("sio2","mgo","feo","cao","cr2o3","al2o3")]
Xc <- Xc[complete.cases(Xc), ]
Xc_scaled <- scale(Xc)

set.seed(1)
km4 <- kmeans(Xc_scaled, centers = 4, nstart = 30)
p <- fviz_cluster(km4, data = Xc_scaled, geom = "point", show.clust.cent = TRUE) +
  labs(title = "Microsonda (OK): k-means (k=4)")
ggsave("fig/micro_cluster.pdf", p, width = 10, height = 6)

# ============================================================
# 5) BOOTSTRAP (Notebook 08)
# ============================================================
sp <- subset(morf2, morphotype=="Spiky")$total_diam_um
rd <- subset(morf2, morphotype=="Rounded")$total_diam_um
sp <- sp[!is.na(sp)]; rd <- rd[!is.na(rd)]

set.seed(1)
B <- 5000
boot_diff <- numeric(B)
for (b in 1:B) {
  sp_b <- sample(sp, size = length(sp), replace = TRUE)
  rd_b <- sample(rd, size = length(rd), replace = TRUE)
  boot_diff[b] <- mean(sp_b) - mean(rd_b)
}
ci <- quantile(boot_diff, probs = c(0.025, 0.975))
diff_obs <- mean(sp) - mean(rd)

p <- ggplot(data.frame(boot_diff = boot_diff), aes(x = boot_diff)) +
  geom_histogram(bins = 40) +
  geom_vline(xintercept = as.numeric(ci), linewidth = 1) +
  geom_vline(xintercept = 0, linetype = 2) +
  geom_vline(xintercept = diff_obs, linewidth = 1) +
  labs(title = "Bootstrap: differenza di medie (Spiky − Rounded)",
       x = "Differenza di media (μm)", y = "Conteggi") +
  base_theme
ggsave("fig/boot_diff.pdf", p, width = 10, height = 6)

mg_ok <- subset(micro, total_flag=="OK")$mg_number
mg_ok <- mg_ok[!is.na(mg_ok)]

set.seed(1)
boot_mean <- numeric(B)
for (b in 1:B) boot_mean[b] <- mean(sample(mg_ok, size = length(mg_ok), replace = TRUE))
ci_mg <- quantile(boot_mean, probs = c(0.025, 0.975))
mean_obs <- mean(mg_ok)

p <- ggplot(data.frame(boot_mean = boot_mean), aes(x = boot_mean)) +
  geom_histogram(bins = 40) +
  geom_vline(xintercept = as.numeric(ci_mg), linewidth = 1) +
  geom_vline(xintercept = mean_obs, linewidth = 1) +
  labs(title = "Bootstrap: media di Mg# (solo Total OK)", x = "Media Mg#", y = "Conteggi") +
  base_theme
ggsave("fig/boot_mg_mean.pdf", p, width = 10, height = 6)

# ============================================================
# 6) PREDIZIONE (Notebook 09): holdout
# ============================================================
dat <- subset(morf2, !is.na(morphotype))
dat$is_spiky <- ifelse(dat$morphotype=="Spiky", 1, 0)
dat <- subset(dat, complete.cases(dat[, c("total_diam_um","wall_thickness_um","inner_total","diaphragm_um","is_spiky")]))

set.seed(1)
n <- nrow(dat)
idx <- sample(1:n, size = floor(0.7*n))
train <- dat[idx, ]; test <- dat[-idx, ]

mod <- glm(is_spiky ~ total_diam_um + wall_thickness_um + inner_total + diaphragm_um,
           data = train, family = binomial)
p_hat <- predict(mod, newdata = test, type = "response")
dfp <- data.frame(p = p_hat, obs = factor(test$is_spiky, levels = c(0,1), labels = c("Rounded","Spiky")))

p <- ggplot(dfp, aes(x = p, fill = obs)) +
  geom_histogram(bins = 30, alpha = 0.6, position = "identity") +
  labs(title = "Probabilità previste (test set, holdout)", x = "P(Spiky)", y = "Conteggi") +
  base_theme
ggsave("fig/pred_prob_hist.pdf", p, width = 10, height = 6)

# ============================================================
# 7) TREND (Notebook 10): confronto modelli + residui
# ============================================================
micro_ok3 <- subset(micro, total_flag=="OK" & !is.na(line) & !is.na(mg_number))
micro_ok3 <- micro_ok3[order(micro_ok3$line), ]

mod_lm <- lm(mg_number ~ line, data = micro_ok3)
mod_poly <- lm(mg_number ~ poly(line, 2, raw = TRUE), data = micro_ok3)
ss <- smooth.spline(micro_ok3$line, micro_ok3$mg_number, cv = TRUE)

grid <- data.frame(line = seq(min(micro_ok3$line), max(micro_ok3$line), length.out = 200))
grid$lm   <- predict(mod_lm, newdata = grid)
grid$poly <- predict(mod_poly, newdata = grid)
grid$spline <- predict(ss, x = grid$line)$y

p <- ggplot(micro_ok3, aes(x = line, y = mg_number)) +
  geom_point(alpha = 0.6) +
  geom_line(data = grid, aes(x = line, y = lm), linewidth = 1) +
  geom_line(data = grid, aes(x = line, y = poly), linewidth = 1, linetype = 2) +
  geom_line(data = grid, aes(x = line, y = spline), linewidth = 1, linetype = 3) +
  labs(title = "Trend Mg# lungo traversa: confronto modelli",
       subtitle = "Linea = lm; tratteggio = polinomio 2°; puntinato = smooth.spline(cv=TRUE)",
       x = "Line", y = "Mg#") +
  base_theme
ggsave("fig/trend_models.pdf", p, width = 10, height = 6)

df_res <- data.frame(
  line = micro_ok3$line,
  fitted = fitted(mod_lm),
  resid = residuals(mod_lm)
)

df_long <- rbind(
  data.frame(x = df_res$line,   y = df_res$resid, panel = "Residui vs Line"),
  data.frame(x = df_res$fitted, y = df_res$resid, panel = "Residui vs Fit")
)

p <- ggplot(df_long, aes(x = x, y = y)) +
  geom_point(alpha = 0.6) +
  geom_hline(yintercept = 0, linetype = 2) +
  facet_wrap(~panel, scales = "free_x") +
  labs(title = "Diagnostica residui (modello lineare)",
       x = "Asse X (variabile diversa per pannello)", y = "Residuo") +
  base_theme
ggsave("fig/trend_residuals.pdf", p, width = 10, height = 6)

# ============================================================
# 8) COVER per le slide (cover.png)
# ============================================================
pA <- ggplot(subset(morf2, !is.na(morphotype)), aes(x = morphotype, y = total_diam_um, fill = morphotype)) +
  geom_boxplot(outlier.alpha = 0.3) +
  labs(title = "Morfometria", x = "", y = "Diametro totale (μm)") +
  base_theme + theme(legend.position = "none")

pB <- ggplot(subset(micro, total_flag=="OK"), aes(x = sio2, y = mgo, color = phase)) +
  geom_point(alpha = 0.8) +
  labs(title = "Microsonda (OK)", x = "SiO2 (wt%)", y = "MgO (wt%)") +
  base_theme

title_grob <- textGrob("Analisi di dataset geologici con R\nMorfometria fossile e microsonda",
                       gp = gpar(fontsize = 22, fontface = "bold"))

cover <- arrangeGrob(pA, pB, ncol = 2, top = title_grob)
ggsave("cover.png", cover, width = 14, height = 8, dpi = 200)

message("Fatto. Figure salvate in fig/ e cover.png generata.")
