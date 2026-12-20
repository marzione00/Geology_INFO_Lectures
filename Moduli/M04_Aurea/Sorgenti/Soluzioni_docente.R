# Aurea M04 - calcoli supplementari alle soluzioni del quaderno.
# I due scenari di ogni esercizio si trovano in Risultati_attesi_laboratori.csv.
source("setup.R", encoding = "UTF-8")
cat("Probabilita di intervallo normale standard\n")
print(pnorm(1)-pnorm(0))
cat("Binomiale: P(K >= 8), n=20, p=.3\n")
print(pbinom(7,20,.3,lower.tail=FALSE))
cat("Intervallo centrale 95% di N(10,2^2)\n")
print(qnorm(c(.025,.975),10,2))
cat("Propagazione: correlazione negativa e maggiore SD log\n")
print(lab_propagazione(rho=-.8)$indicatori)
print(lab_propagazione(rho=0,cv=.3)$indicatori)
cat("CV e correlazione nella scala originale: s=.3, corrlog=.8\n")
s <- .3; corrlog <- .8
print(c(cv_originale=sqrt(expm1(s^2)),
        corr_originale=expm1(corrlog*s^2)/expm1(s^2)))
cat("Densita fisica: confrontare le componenti di incertezza\n")
m0 <- 106; v0 <- 40; um <- 1; uv <- .6
u_rho <- function(um,uv) (m0/v0)*sqrt((um/m0)^2+(uv/v0)^2)
print(c(iniziale=u_rho(um,uv),
        volume_migliorato=u_rho(um,uv/2),
        massa_migliorata=u_rho(um/2,uv)))
