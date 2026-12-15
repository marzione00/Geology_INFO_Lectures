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

pacchetti <- c('ggplot2','jsonlite','dplyr','class','cluster','rpart','randomForest','sf','terra','tseries','knitr')
assenti <- pacchetti[!vapply(pacchetti,requireNamespace,logical(1),quietly=TRUE)]
if(length(assenti)) stop(paste('Pacchetti mancanti:',paste(assenti,collapse=', '),'. Eseguire esplicitamente 00_installazione.R prima delle analisi.'))
if(!capabilities('cairo')) stop('Il salvataggio delle figure richiede il supporto Cairo di R.')
if(!nzchar(Sys.which('git'))) stop('Installare Git per il macroprogetto P10.')
writeLines(capture.output(sessionInfo()),'risultati/verifiche/ambiente_R.txt')
write.csv(data.frame(pacchetto=pacchetti,versione=vapply(pacchetti,function(p)as.character(packageVersion(p)),character(1))),'risultati/verifiche/versioni_R.csv',row.names=FALSE)
cat('Dipendenze R disponibili. Verificare che Nimbus Sans sia installato per le figure Cairo.\n')
