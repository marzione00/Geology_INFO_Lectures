# Gemina M06 - soluzione 4
# La potenza cresce da.47790 a.97111, per un totale di 60 e 240 unità indipendenti. È specifica per delta=.5, sd=1 e alpha=.05. Non è la probabilità che il risultato osservato sia vero. Non è una formula generale per la potenza del test di Welch con varianze diverse.
# Gemina M06 - Pianificare la numerosità
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-potenza
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_potenza()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_potenza(n = 120)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
