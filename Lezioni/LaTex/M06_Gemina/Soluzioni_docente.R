# Eseguire dalla radice del progetto.
source("setup.R", encoding="UTF-8")
pdf("Risultati/Figure_soluzioni.pdf", width=9, height=5.5)
for (f in sort(list.files("Docente", pattern="[.]R$", full.names=TRUE))) {
  cat("\n", f, "\n")
  source(f, encoding="UTF-8")
}
dev.off()
