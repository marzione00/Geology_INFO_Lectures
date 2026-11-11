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

# Mini-progetto: una scheda modello con limiti
# Laboratorio R autonomo; eseguire dalla cartella Laboratori/R.

# Nessuna installazione automatica durante l'analisi.
find_root <- function(start=getwd()) {
  p<-normalizePath(start,mustWork=TRUE)
  repeat {
    if(file.exists(file.path(p,'Corso_Geologia.Rproj'))) return(p)
    q<-dirname(p);if(identical(p,q)) stop('Aprire il progetto Corso_Geologia.Rproj.');p<-q
  }
}
root<-find_root();out<-file.path(root, "risultati", "Esercizi",'M16_N20')
dir.create(out,recursive=TRUE,showWarnings=FALSE)
need<-function(pkg) {if(!requireNamespace(pkg,quietly=TRUE)) stop(paste('Installare prima il pacchetto',pkg))}
read_data<-function(name) read.csv(file.path(root,'dati',name),stringsAsFactors=FALSE,check.names=FALSE)
d<-read_data('ml_v3.csv')
casuali<-read_data('casuali_comuni_v3.csv');u<-casuali$u;z<-casuali$z
set.seed(20261104)
cat('Input:',file.path(root,'dati','ml_v3.csv'),'\nOutput:',out,'\n')



# Analisi principale: Mini-progetto: una scheda modello con limiti
features<-c('SiO2','CaO','MgO','FeO','densita')
tr<-d$split=='train';te<-d$split=='test';lev<-sort(unique(d$litologia))
ytr<-factor(d$litologia[tr],levels=lev);yte<-factor(d$litologia[te],levels=lev)
X<-as.matrix(d[features]);mu<-colMeans(X[tr,,drop=FALSE]);s<-apply(X[tr,,drop=FALSE],2,sd)
Ztr<-scale(X[tr,,drop=FALSE],center=mu,scale=s);Zte<-scale(X[te,,drop=FALSE],center=mu,scale=s)
centroid_predict<-function(A,y,B){lv<-sort(unique(as.character(y)));C<-t(sapply(lv,function(k)colMeans(A[as.character(y)==k,,drop=FALSE])));dist<-sapply(1:nrow(C),function(j)rowSums(sweep(B,2,C[j,],'-')^2));lv[max.col(-dist,ties.method='first')]}
pred<-centroid_predict(Ztr,ytr,Zte);risultato<-data.frame(id=d$id[te],stazione=d$stazione[te],vera=as.character(yte),predetta=pred);writeLines(c('Modello: nearest centroid standardizzato','Scaling: stimato sul training','Test: stazioni con suffisso 6','Dominio: dati sintetici v3','Limite: confronto didattico, non classificazione geologica certificata'),file.path(out,'MODEL_CARD.txt'));stopifnot(nrow(risultato)==30,!anyDuplicated(risultato$id))


print(risultato)
write.csv(risultato,file.path(out,'risultato.csv'),row.names=FALSE,na='')


writeLines(capture.output(sessionInfo()),file.path(out,'sessione_R.txt'))
