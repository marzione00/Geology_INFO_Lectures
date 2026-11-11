# Percorsi: funziona con Rscript o source(), anche da un'altra cartella.
local({
  files <- unlist(lapply(sys.frames(), function(e) e$ofile), use.names = FALSE)
  arg <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE))
  arg <- vapply(arg, function(p) if (file.exists(p)) p else gsub("~+~", " ", p, fixed = TRUE), character(1))
  starts <- unique(c(dirname(normalizePath(c(files, arg), mustWork = FALSE)), getwd()))
  found <- NULL
  for (start in starts) {
    p <- normalizePath(start, winslash = "/", mustWork = FALSE)
    repeat {
      if (file.exists(file.path(p, "Corso_Geologia.Rproj")) && dir.exists(file.path(p, "Supporto"))) {
        found <- p; break
      }
      parent <- dirname(p)
      if (identical(parent, p)) break
      p <- parent
    }
    if (!is.null(found)) break
  }
  if (is.null(found)) stop("Aprire Laboratori/R/Corso_Geologia.Rproj o eseguire il file con Rscript.")
  setwd(found)
  for (d in c("risultati", "risultati/verifiche", "risultati/Esercizi"))
    dir.create(d, recursive = TRUE, showWarnings = FALSE)
})

# K-means: centroidi e variabilità interna
# Laboratorio R autonomo; eseguire dalla cartella Laboratori/R.

# Questo blocco prepara soltanto percorsi, funzioni di servizio e riproducibilità.
# Non scarica dati, non installa pacchetti, non elimina oggetti e non modifica i CSV.
trova_radice <- function() {
  p <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)
  repeat {
    if (file.exists(file.path(p, "Corso_Geologia.Rproj"))) return(p)
    genitore <- dirname(p)
    if (identical(p, genitore)) stop("Aprire Corso_Geologia.Rproj e riprovare.")
    p <- genitore
  }
}
root <- trova_radice()
source(file.path(root, "Supporto", "funzioni_comuni.R"), local = TRUE)
ctx <- inizia_notebook("M08_N11")
set.seed(1016)
options(width = 100, digits = 5)
if (requireNamespace("knitr", quietly = TRUE)) {
  knitr::opts_chunk$set(echo = TRUE, error = FALSE, warning = TRUE, message = TRUE,
                       fig.width = 8, fig.height = 5, dpi = 120, fig.align = "center")
}


# Preparazione: Preparare le distanze senza usare l’etichetta
r <- leggi_dati("rocce_simulate.csv")
v <- c("SiO2","CaO","MgO","FeO","densita","grana_mm","colore","fossili")
X <- as.matrix(r[v])
stopifnot(all(is.finite(X)),all(apply(X,2,sd)>0))
Z <- scale(X)
D <- dist(Z,method="euclidean")
range(D)
stopifnot(nrow(Z)==90L)


# Analisi principale: K-means: centroidi e variabilità interna
set.seed(816)
km3 <- kmeans(Z,centers=3,nstart=50,iter.max=100)
km3$size
km3$centers
c(WSS=km3$tot.withinss,totale=km3$totss)
# Controllo della funzione obiettivo usando le assegnazioni.
WSS_manual <- sum((Z-km3$centers[km3$cluster,,drop=FALSE])^2)
stopifnot(abs(WSS_manual-km3$tot.withinss)<1e-8)
