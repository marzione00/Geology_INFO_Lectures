# Gemina M06 - soluzione 11
# La stima passa da-.09712 a.18198, l’ampiezza da 1.07949 a.55296; i p sono.71911 e.19600. In entrambi gli scenari l’IC contiene 0. La conclusione deve mantenere l’incertezza: equivalenza richiede margini sostantivi fissati e un procedimento dedicato. Nel simulatore non sono assegnate unità fisiche né una soglia scientifica.
# Gemina M06 - Scrivere il risultato
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-relazione
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_relazione()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_relazione(n = 120)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
