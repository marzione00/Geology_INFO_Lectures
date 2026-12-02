# Gemina M06 - soluzione 6
# Fra tau 3 e 5 le differenze e il SE appaiato restano identici (entro arrotondamento), mentre SE indipendente sale da.68661 a 1.05640. Var(D)=2 nel generatore, indipendentemente da tau. Nota R: a tau 0 rnorm con sd 0 non consuma estrazioni; con lo stesso seed cambia quindi la sequenza degli errori successivi. L’invarianza numerica non va promessa per quel confronto.
# Gemina M06 - Conservare le coppie
# Aprire Gemina_M06.Rproj; eseguire dalla cartella del progetto.
# https://marzione00.github.io/Lab_Geo/#laboratorio/m06-appaiati
source("setup.R", encoding = "UTF-8")

# Discussione: scrivere una previsione prima di eseguire le chiamate.
# La base usa esattamente i valori iniziali del sito.
rA <- lab_appaiati()
# La variante cambia un solo parametro, mantenendo seed = 17.
rB <- lab_appaiati(tau = 5)

# $metrics estrae le statistiche; rbind le mette in due righe.
confronto <- rbind(base = rA$metrics, variante = rB$metrics)
print(confronto)
# $data contiene i dati del grafico, senza arrotondamento.
head(rA$data)
grafico_lab(rA)
grafico_lab(rB)
# Discussione: rispondere alla domanda nel quaderno e discutere il limite.
