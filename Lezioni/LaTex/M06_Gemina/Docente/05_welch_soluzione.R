# Gemina M06 - soluzione 5
# A ratio 2 la varianza di B è 4 volte quella di A; a ratio 1 le varianze di popolazione coincidono. SE scende in questo confronto da.47883 a.26846. Welch usa le varianze campionarie separatamente senza imporre che siano identiche.
# Gemina M06 - Separare le due varianze
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-welch
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_welch()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_welch(ratio = 1)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
