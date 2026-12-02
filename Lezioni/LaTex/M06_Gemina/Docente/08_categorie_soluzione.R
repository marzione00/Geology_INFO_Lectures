# Gemina M06 - soluzione 8
# Con count 18 entrambe le proporzioni sono.3; osservati e attesi coincidono, chi-quadrato è 0 e i due p sono 1. Con count 25, p asintotico=.20531 e Fisher=.23613. La differenza riflette i riferimenti diversi, non un criterio per scegliere il risultato più favorevole. I conteggi sono assegnati; seed non conta.
# Gemina M06 - Confrontare le proporzioni
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-categorie
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_categorie()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_categorie(count = 18)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
