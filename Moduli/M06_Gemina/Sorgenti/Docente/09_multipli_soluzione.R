# Gemina M06 - soluzione 9
# FWER teorica grezza cresce da.64151 a.99408. La famiglia mostrata ha 1 e 4 rifiuti grezzi, e 1 dopo Holm in entrambi i casi. Un rifiuto dopo Holm non contraddice il controllo della FWER, che riguarda la probabilità nelle ripetizioni. Per stimarla occorrono molte famiglie e un indicatore di almeno un errore per famiglia.
# Gemina M06 - Definire la famiglia di test
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-multipli
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_multipli()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_multipli(m = 100)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
