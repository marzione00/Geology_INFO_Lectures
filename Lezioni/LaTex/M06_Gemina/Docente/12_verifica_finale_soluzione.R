# Soluzione della verifica finale e del calcolo a mano della slide 91.
# Eseguire dalla radice del progetto Gemina_M06.
source("setup.R",encoding="UTF-8")
f <- read.csv("Dati/fossili_simulati.csv")
variabili <- c("diametro_tot_um","diametro_int_um")
ris <- do.call(rbind,lapply(variabili,function(nome){
  a <- f[[nome]][f$morfotipo=="Rounded"]
  b <- f[[nome]][f$morfotipo=="Spiky"]
  tt <- t.test(b,a,var.equal=FALSE)
  data.frame(variabile=nome,n_R=length(a),n_S=length(b),
    differenza=mean(b)-mean(a),SE=tt$stderr,
    IC95_inf=tt$conf.int[1],IC95_sup=tt$conf.int[2],
    p=tt$p.value)
}))
ris$p_Holm <- p.adjust(ris$p,method="holm")
print(ris)
dir.create("Risultati",showWarnings=FALSE)
write.csv(ris,"Risultati/Verifica_finale_due_contrasti.csv",row.names=FALSE)
# I due esiti sullo stesso fossile sono dipendenti. Holm mantiene il
# controllo della FWER per p-value marginali validi anche in dipendenza.
# I due IC95% riportati sono marginali; la loro copertura congiunta
# non e stata controllata al 95% da p.adjust().

# Slide 91: identita delle medie sulle stesse coppie complete.
prima <- c(10,12,9,11,13)
dopo <- c(10.4,12.1,9.7,10.8,13.5)
d <- dopo-prima
stopifnot(isTRUE(all.equal(mean(d),mean(dopo)-mean(prima))),
          abs(mean(d)-.3)<1e-12,
          abs(var(d)-.125)<1e-12)
print(c(media=mean(d),varianza=var(d),SE=sd(d)/sqrt(length(d))))
# Varianza: [(.1)^2+(-.2)^2+(.4)^2+(-.5)^2+(.2)^2]/4=.125.
# SE = sqrt(.125/5)=.158113883008419.
