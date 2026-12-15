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

p <- read.csv('dati/processi_simulati.csv')
stopifnot(requireNamespace('tseries',quietly=TRUE))
x <- p$ar1
tseries::adf.test(x,k=4)
tseries::kpss.test(x,null='Level')
tseries::kpss.test(x,null='Trend')
# Conservare anche gli avvisi sui limiti
# delle probabilità tabulate.
