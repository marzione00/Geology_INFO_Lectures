# clustering_geologia_figures.R
# Dataset didattico simulato + figure per una presentazione di clustering (Geologia I)
# Output: dataset_geologia_clustering_inventato.csv e 10 PNG in ./fig/

set.seed(42)

png169 <- function(filename, w=1600, h=900, res=180) {
  dir.create("fig", showWarnings = FALSE)
  png(filename = file.path("fig", filename), width = w, height = h, res = res)
}

clip <- function(x, lo, hi) pmax(lo, pmin(hi, x))

# -------------------------
# 1) Dataset inventato ma plausibile
# -------------------------
n_per <- 30
Lith <- c(rep("Basalto", n_per), rep("Arenaria", n_per), rep("Calcare", n_per))

# Basalto
SiO2_b <- rnorm(n_per, 50, 4)
CaO_b  <- rnorm(n_per, 10, 2)
MgO_b  <- rnorm(n_per,  9, 2)
FeO_b  <- rnorm(n_per, 10, 2)
dens_b <- rnorm(n_per, 3.00, 0.07)
gr_b   <- rlnorm(n_per, log(0.06), 0.35)
col_b  <- rnorm(n_per, 85, 8)
fos_b  <- rnorm(n_per,  2, 4)

# Arenaria
SiO2_a <- rnorm(n_per, 70, 5)
CaO_a  <- rnorm(n_per,  4, 2)
MgO_a  <- rnorm(n_per,  1.4, 0.7)
FeO_a  <- rnorm(n_per,  2.8, 1.2)
dens_a <- rnorm(n_per, 2.55, 0.08)
gr_a   <- rlnorm(n_per, log(0.35), 0.65)
col_a  <- rnorm(n_per, 40, 12)
fos_a  <- rnorm(n_per, 10, 10)

# Calcare
SiO2_c <- rnorm(n_per, 12, 4)
CaO_c  <- rnorm(n_per, 50, 4)
MgO_c  <- rnorm(n_per,  2, 1)
FeO_c  <- rnorm(n_per,  1.6, 0.9)
dens_c <- rnorm(n_per, 2.72, 0.06)
gr_c   <- rlnorm(n_per, log(0.08), 0.40)
col_c  <- rnorm(n_per, 18, 10)
fos_c  <- rnorm(n_per, 75, 15)

SiO2 <- c(SiO2_b, SiO2_a, SiO2_c)
CaO  <- c(CaO_b,  CaO_a,  CaO_c)
MgO  <- c(MgO_b,  MgO_a,  MgO_c)
FeO  <- c(FeO_b,  FeO_a,  FeO_c)
dens <- c(dens_b, dens_a, dens_c)
gr   <- c(gr_b,   gr_a,   gr_c)
col  <- c(col_b,  col_a,  col_c)
fos  <- c(fos_b,  fos_a,  fos_c)

SiO2 <- clip(SiO2,  0, 80)
CaO  <- clip(CaO,   0, 60)
MgO  <- clip(MgO,   0, 20)
FeO  <- clip(FeO,   0, 20)
dens <- clip(dens, 2.3, 3.2)
gr   <- clip(gr, 0.01, 2.5)
col  <- clip(col, 0, 100)
fos  <- clip(fos, 0, 100)

df <- data.frame(
  SiO2=SiO2, CaO=CaO, MgO=MgO, FeO=FeO,
  densita=dens, grana_mm=gr, colore=col, fossili=fos,
  Litologia_vera=as.factor(Lith)
)

write.csv(df, "dataset_geologia_clustering_inventato.csv", row.names = FALSE)

vars <- c("SiO2","CaO","MgO","FeO","densita","grana_mm","colore","fossili")
Xraw <- df[, vars]
X    <- scale(Xraw)

# -------------------------
# 2) Figure
# -------------------------

# 01: overview
png169("01_dataset_overview.png")
par(mfrow=c(1,3), mar=c(4,4,2,1))
hist(df$SiO2, breaks=18, main="Distribuzione SiO2 (wt%)", xlab="SiO2", col="grey80", border="white")
hist(df$CaO,  breaks=18, main="Distribuzione CaO (wt%)",  xlab="CaO",  col="grey80", border="white")
hist(df$densita, breaks=18, main="Distribuzione densità", xlab="g/cm3", col="grey80", border="white")
dev.off()

# 02: SiO2 vs CaO
png169("02_sio2_cao_scatter.png")
cols <- c("Basalto"="#444444", "Arenaria"="#888888", "Calcare"="#BBBBBB")
plot(df$SiO2, df$CaO, pch=19, cex=0.9,
     col=cols[as.character(df$Litologia_vera)],
     xlab="SiO2 (wt%)", ylab="CaO (wt%)",
     main="SiO2 vs CaO (colore = litologia vera, solo per controllo)")
legend("topright", legend=names(cols), col=cols, pch=19, bty="n")
grid()
dev.off()

# 03: standardization effect
png169("03_standardization_effect.png")
sd_raw <- apply(Xraw, 2, sd)
sd_sc  <- apply(X,    2, sd)
par(mar=c(7,4,2,1))
barplot(rbind(sd_raw, sd_sc),
        beside=TRUE, las=2,
        col=c("grey70","grey40"),
        main="Confronto delle scale (deviazione standard)",
        ylab="Deviazione standard")
legend("topright", legend=c("dati grezzi","standardizzato"), fill=c("grey70","grey40"), bty="n")
dev.off()

# 04: correlation heatmap
png169("04_correlation_heatmap.png")
C <- cor(Xraw)
par(mar=c(7,7,2,1))
image(1:ncol(C), 1:ncol(C), t(C[ncol(C):1,]),
      axes=FALSE, xlab="", ylab="", main="Correlazioni tra variabili (dati grezzi)")
axis(1, at=1:ncol(C), labels=colnames(C), las=2)
axis(2, at=1:ncol(C), labels=rev(colnames(C)), las=2)
box()
dev.off()

# Elbow & silhouette
ks <- 2:7
wss <- numeric(length(ks))
sil <- numeric(length(ks))

if (!requireNamespace("cluster", quietly = TRUE)) {
  stop("Pacchetto 'cluster' non disponibile. Installalo con install.packages('cluster')")
}

D <- dist(X)

for (i in seq_along(ks)) {
  k <- ks[i]
  km <- kmeans(X, centers=k, nstart=30)
  wss[i] <- km$tot.withinss
  s <- cluster::silhouette(km$cluster, D)
  sil[i] <- mean(s[,3])
}

# 05: elbow
png169("05_elbow.png")
plot(ks, wss, type="b", pch=19, xlab="k (numero di cluster)", ylab="SSE intra-cluster",
     main="Metodo del gomito (Elbow)")
grid()
dev.off()

# 06: silhouette
png169("06_silhouette.png")
plot(ks, sil, type="b", pch=19, xlab="k (numero di cluster)", ylab="Silhouette media",
     main="Indice di silhouette (media)")
grid()
dev.off()

# Fit final k=3
k_final <- 3
km3 <- kmeans(X, centers=k_final, nstart=50)
cl <- km3$cluster

# 07: PCA
pca <- prcomp(X, scale. = FALSE)
PC <- pca$x[,1:2]
png169("07_pca_clusters.png")
plot(PC[,1], PC[,2], pch=19, cex=0.95,
     col=c("grey30","grey55","grey75")[cl],
     xlab="PC1", ylab="PC2",
     main="PCA (2D) con cluster K-means (k=3)")
legend("topright", legend=paste0("Cluster ", 1:3),
       col=c("grey30","grey55","grey75"), pch=19, bty="n")
grid()
dev.off()

# 08: dendrogram
hc <- hclust(D, method="ward.D2")
png169("08_dendrogram.png")
plot(hc, labels=FALSE, main="Clustering gerarchico (Ward): dendrogramma", xlab="", ylab="Distanza")
rect.hclust(hc, k=3, border="grey30")
dev.off()

# 09: cluster profiles (means in z-score)
means <- aggregate(as.data.frame(X), by=list(cluster=cl), FUN=mean)
rownames(means) <- paste0("Cluster ", means$cluster)
means$cluster <- NULL
png169("09_cluster_profiles.png")
matplot(t(as.matrix(means)), type="l", lwd=3, lty=1,
        xaxt="n", xlab="Variabili", ylab="Media (z-score)",
        main="Profili medi dei cluster (variabili standardizzate)")
axis(1, at=1:ncol(means), labels=colnames(means), las=2)
abline(h=0, col="grey80")
legend("topright", legend=rownames(means), lwd=3, bty="n")
grid()
dev.off()

# 10: outliers (distance to centroid)
cent <- km3$centers
dist2 <- numeric(nrow(X))
for (i in 1:nrow(X)) {
  cidx <- cl[i]
  dist2[i] <- sum((X[i,] - cent[cidx,])^2)
}
png169("10_outliers.png")
plot(dist2, pch=19, col="grey50",
     xlab="Campione (indice)", ylab="Distanza^2 dal centroide",
     main="Campioni potenzialmente anomali (outlier)")
abline(h=quantile(dist2, 0.95), lty=2, col="grey30")
grid()
dev.off()

message("Output completato: CSV + 10 figure in ./fig/")
