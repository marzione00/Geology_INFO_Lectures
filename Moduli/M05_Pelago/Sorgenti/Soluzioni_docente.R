# Pelago M 05 - soluzioni e controlli per il docente.
# Eseguire dalla cartella del progetto. R base.
source("setup.R", encoding = "UTF-8")
dir.create("Risultati", showWarnings = FALSE)
pdf("Risultati/Figure_soluzioni_docente.pdf", width = 9, height = 5.5)

# 01 - Pesi. Le due medie coincidono nel disegno bilanciato.
rA <- lab_estimandi(nHigh = 40)
rB <- lab_estimandi(nHigh = 10)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(data.frame(stazione = c("A","B","C"),
  peso_misure_A = c(10,10,40)/60, peso_stazioni = rep(1/3,3)))
print(c(bersaglio_misure_A = (10*5+10*6+40*12)/60,
        bersaglio_stazioni = mean(c(5,6,12))))
boxplot(valore ~ stazione, rA$dati, xlab = "Stazione", ylab = "Valore simulato")
abline(h = rA$indicatori, col = c("#087C74","#C57E42"), lty = c(1,2))

# 02 - Bias assegnato e varianza diminuiscono in modo distinto.
rA <- lab_selezione(n = 60)
rB <- lab_selezione(n = 240)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(data.frame(n = c(60,240), bias = -1,
  SE = 2/sqrt(c(60,240)), MSE_teorico = 4/c(60,240)+1))
hist(subset(rA$dati, disegno == "Selezionato")$valore,
  main = "Stime selezionate: bersaglio 10", xlab = "Stima", col = "#C57E42")
abline(v = c(9,10), lty = c(1,2))

# 03 - Entrambe le popolazioni hanno media 1 e varianza 1.
rA <- lab_distribuzioni()
rB <- lab_distribuzioni(population = "exp")
print(rbind(A = rA$indicatori, B = rB$indicatori))
small <- lab_distribuzioni(n = 12, B = 1000, population = "exp")
par(mfrow = c(1,2))
hist(small$dati$media, main = "Esponenziale: n=12", xlab = "Media")
hist(rB$dati$media, main = "Esponenziale: n=60", xlab = "Media")
par(mfrow = c(1,1))

# 04 - Equicorrelazione dell'intera campagna, varianza individuale 1.
rA <- lab_dipendenza(rho = .2)
rB <- lab_dipendenza(rho = 0)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(c(neff_A = 60/(1+59*.2), neff_B = 60))
hist(rA$dati$media, main = "Medie con effetto comune di campagna", xlab = "Media")
abline(v = c(-1.96,1.96)/sqrt(60), lty = 2, col = "#C57E42")

# 05 - La copertura usa tutteB repliche. Disegno dei primi 80 intervalli.
rA <- lab_intervalli(rho = 0)
rB <- lab_intervalli(rho = .2)
print(rbind(A = rA$indicatori, B = rB$indicatori))
d <- rB$mostrati
plot(d$media, d$replica, xlim = range(d$inferiore,d$superiore),
  xlab = "Media e IC di Student calcolato come iid", ylab = "Replica",
  col = ifelse(d$copre,"#087C74","#C57E42"), pch = 16)
segments(d$inferiore,d$replica,d$superiore,d$replica,
  col = ifelse(d$copre,"#087C74","#C57E42"))
abline(v = 10, lty = 2)

# 06 - B cambia, il campione resta identico.
rA <- lab_bootstrap(B = 200)
rB <- lab_bootstrap(B = 800)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(identical(rA$campione,rB$campione))
print(c(SE_empirico_esatto_condizionale =
  sqrt((length(rA$campione)-1)/length(rA$campione)^2 * var(rA$campione))))
hist(rB$dati$media, main = "Bootstrap: B=800", xlab = "Media ricampionata")
abline(v = rB$indicatori[c("inferiore","superiore")], lty = 2)

# 07 - 12 unità indipendenti, ciascuna con 6 misure. tau e' una SD.
rA <- lab_ricampionamento(tau = 2)
rB <- lab_ricampionamento(tau = 0)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(data.frame(tau = c(2,0), rho = c(4/5,0),
  SE_popolazione = sqrt(c(4,0)/12+1/72)))
# tau 0 toglie la componente comune. I due SE stimati possono ancora differire.
boxplot(media ~ metodo, rA$dati, xlab = "", ylab = "Media bootstrap")

# 08 - Blocchi circolari: preservano segmenti, con giunzioni artificiali.
rA <- lab_blocchi(length = 8)
rB <- lab_blocchi(length = 1)
rC <- lab_blocchi(length = 16)
print(rbind(L8 = rA$indicatori,L1 = rB$indicatori,L16 = rC$indicatori))
print(((117-1+0:7) %% 120)+1)  # 117,118,119,120,1,2,3,4
h <- 1:119
print(c(SE_AR1_esatto = sqrt((120+2*sum((120-h)*.7^h))/120^2)))
plot(rA$campione, type = "l", xlab = "Tempo", ylab = "Serie AR(1) simulata")

# 09 - R=30 ripetizioni dell'algoritmo su uno stesso campione.
rA <- lab_precisione(B = 200)
rB <- lab_precisione(B = 800)
print(rbind(A = rA$indicatori, B = rB$indicatori))
print(identical(rA$campione,rB$campione))
plot(rA$dati$x,rA$dati$y, pch = 16, col = "#C57E42",
  ylim = range(rA$dati$y,rB$dati$y),
  xlab = "Ripetizione del calcolo", ylab = "Limite superiore 97,5%")
points(rB$dati$x,rB$dati$y,pch = 17,col = "#087C74")
legend("topright",c("B=200","B=800"),pch = c(16,17),col = c("#C57E42","#087C74"))
dev.off()
cat("Soluzioni completate. Figure in Risultati/Figure_soluzioni_docente.pdf\n")

