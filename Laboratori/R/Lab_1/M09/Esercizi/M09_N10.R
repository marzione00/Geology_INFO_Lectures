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

# Tre processi, tre domande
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
ctx <- inizia_notebook("M09_N10")
set.seed(1018)
options(width = 100, digits = 5)
if (requireNamespace("knitr", quietly = TRUE)) {
  knitr::opts_chunk$set(echo = TRUE, error = FALSE, warning = TRUE, message = TRUE,
                       fig.width = 8, fig.height = 5, dpi = 120, fig.align = "center")
}


# Analisi principale: Tre processi, tre domande
p <- leggi_dati("processi_simulati.csv")
richiedi_colonne(p,c("passo","rumore_bianco","ar1","random_walk"))
stopifnot(nrow(p)==300,!anyNA(p))
stile_grafico()
matplot(p$passo,p[c("rumore_bianco","ar1","random_walk")],type="l",lty=1,
        col=palette_geo[1:3],xlab="Passo",ylab="Unità simulate",main="Realizzazioni simulate")
legend("topleft",c("Rumore bianco","AR(1)","Random walk"),col=palette_geo[1:3],lty=1,bty="n")
