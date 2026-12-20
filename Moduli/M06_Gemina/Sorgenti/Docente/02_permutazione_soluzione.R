# Gemina M06 - soluzione 2
# Il campione e T osservato restano identici, così come le prime 200 permutazioni. Il p cambia per l’approssimazione Monte Carlo; non deve diminuire sistematicamente aumentando B. Le risoluzioni sono 1/201 e 1/1001. La correzione+1 include il risultato osservato e impedisce p=0.
# Gemina M06 - Costruire il riferimento nullo
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-permutazione
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_permutazione()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_permutazione(B = 1000)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
