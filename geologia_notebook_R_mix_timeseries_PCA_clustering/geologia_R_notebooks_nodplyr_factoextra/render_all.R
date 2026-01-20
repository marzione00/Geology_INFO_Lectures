# Renderizza tutti i notebook in HTML (serve R + rmarkdown)
# Uso da terminale nella cartella geologia_R_notebooks_nodplyr_factoextra:
#   Rscript render_all.R

pkgs <- c('rmarkdown','ggplot2','forecast','FactoMineR','factoextra')
missing <- pkgs[!sapply(pkgs, requireNamespace, quietly = TRUE)]
if (length(missing) > 0) {
  message('Mancano pacchetti: ', paste(missing, collapse=', '))
  message('Installa con: install.packages(c(', paste(sprintf('"%s"', missing), collapse=', '), '))')
  quit(status = 1)
}

rmd_files <- list.files('notebooks', pattern='\\.Rmd$', full.names=TRUE)
if (length(rmd_files) == 0) stop('Nessun .Rmd trovato in notebooks/')

dir.create('rendered', showWarnings = FALSE)

for (ff in rmd_files) {
  message('Rendering: ', ff)
  out <- rmarkdown::render(ff, output_format = 'html_notebook', output_dir = 'rendered', quiet = TRUE)
  message('  -> ', out)
}
message('Fatto. Output in ./rendered')


results <- data.frame(file=character(), status=character(), message=character(), stringsAsFactors=FALSE)

for (f in rmd_files) {
  cat('Rendering:', f, '\n')
  out <- tryCatch({
    rmarkdown::render(f, quiet = TRUE)
    data.frame(file=f, status='OK', message='', stringsAsFactors=FALSE)
  }, error = function(e) {
    data.frame(file=f, status='FAIL', message=conditionMessage(e), stringsAsFactors=FALSE)
  })
  results <- rbind(results, out)
}

print(results)
if (any(results$status == 'FAIL')) quit(status = 1)
