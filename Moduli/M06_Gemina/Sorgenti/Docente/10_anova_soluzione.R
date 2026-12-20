# Gemina M06 - soluzione 10
# Con ratio 1 le quattro deviazioni standard sono 1; con ratio 2 sono 1,4/3,5/3,2. H 0 pone uguali le quattro medie. Rifiutarla indica almeno una differenza e non dimostra tutte le differenze a coppie. Pianificare i contrasti e la loro correzione prima di interpretare confronti successivi.
# Gemina M06 - Confrontare quattro medie
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-anova
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_anova()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_anova(ratio = 1)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
