# Gemina M06 - soluzione 1
# Con seed fisso e n invariato, cambiare delta da 1 a 0 sottrae esattamente 1 a tutti i valori B: stima ed estremi scendono di 1, mentre SE e ampiezza restano uguali. L’errore campionario non scompare sotto l’ipotesi nulla.
# Gemina M06 - Definire il contrasto B - A
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-contrasto
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_contrasto()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_contrasto(delta = 0)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
