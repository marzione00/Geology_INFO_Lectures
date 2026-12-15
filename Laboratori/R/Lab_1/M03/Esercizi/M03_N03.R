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

# Quando mancano le categorie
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
ctx <- inizia_notebook("M03_N03")
set.seed(1005)
options(width = 100, digits = 5)
if (requireNamespace("knitr", quietly = TRUE)) {
  knitr::opts_chunk$set(echo = TRUE, error = FALSE, warning = TRUE, message = TRUE,
                       fig.width = 8, fig.height = 5, dpi = 120, fig.align = "center")
}


# Preparazione: Il campione da descrivere
f <- leggi_dati("fossili_simulati.csv")
richiedi_colonne(f, c("id", "morfotipo", "diametro_tot_um", "spessore_um"))
stopifnot(nrow(f) == 160L, anyDuplicated(f$id) == 0L)
stopifnot(all(is.finite(f$diametro_tot_um)))
str(f)
table(f$morfotipo)


# Preparazione: Frequenza assoluta, relativa e percentuale
conteggi <- table(f$morfotipo)
frequenze <- data.frame(
  morfotipo = names(conteggi),
  n = as.integer(conteggi),
  proporzione = as.numeric(prop.table(conteggi)),
  percentuale = 100 * as.numeric(prop.table(conteggi)))
frequenze
stopifnot(sum(frequenze$n) == nrow(f))
stopifnot(abs(sum(frequenze$proporzione) - 1) < 1e-12)


# Analisi principale: Quando mancano le categorie
copia <- f
copia$morfotipo[1:6] <- NA_character_
table(copia$morfotipo, useNA = "ifany")
n_noti <- sum(!is.na(copia$morfotipo))
n_spiky <- sum(copia$morfotipo == "Spiky", na.rm = TRUE)
data.frame(
  denominatore = c("Tutti gli individui", "Solo morfotipo noto"),
  n_denominatore = c(nrow(copia), n_noti),
  percentuale_Spiky = 100 * n_spiky / c(nrow(copia), n_noti))
