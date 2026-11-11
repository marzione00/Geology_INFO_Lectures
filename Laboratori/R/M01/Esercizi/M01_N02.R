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

# Una funzione, un argomento, un risultato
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
ctx <- inizia_notebook("M01_N02")
set.seed(1001)
options(width = 100, digits = 5)
if (requireNamespace("knitr", quietly = TRUE)) {
  knitr::opts_chunk$set(echo = TRUE, error = FALSE, warning = TRUE, message = TRUE,
                       fig.width = 8, fig.height = 5, dpi = 120, fig.align = "center")
}


# Preparazione: Prima di digitare: definire la domanda
# Un oggetto di testo può registrare la domanda, non soltanto i numeri.
domanda <- "Confrontare la densità dei 24 provini simulati di A e B"
popolazione_accessibile <- "Provini delle sei stazioni del caso didattico"
domanda
popolazione_accessibile


# Analisi principale: Una funzione, un argomento, un risultato
# Massa in grammi e volume in centimetri cubi di un singolo provino.
massa_g <- 107.2
volume_cm3 <- 40
rho <- massa_g / volume_cm3
rho
round(rho, digits = 2)
# 1 g/cm^3 equivale a 1000 kg/m^3.
rho_kg_m3 <- rho * 1000
rho_kg_m3
