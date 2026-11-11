# 10 notebook R (R Markdown) – Regressioni polinomiali (geologia) • versione varia e colorata
**NO tidyverse** • grafici **sempre ggplot2** • esempi in contesti geologici diversi

## Idee chiave (in stile “primo anno”)
- Un polinomio è un modo **empirico** per descrivere una curva (valido nel range osservato).
- Il grado si sceglie confrontando modelli (RMSE/MAE + AIC/BIC + residui), non “a sentimento”.
- Esistono basi diverse per i polinomi:
  - potenze raw: `I(x^2)`, `I(x^3)`, …
  - `poly(x, degree, raw=TRUE)` (equivalente alle potenze, ma più comodo)
  - `poly(x, degree)` (polinomi **ortogonali**, spesso più stabili)
  - basi “speciali” per gradi più alti (es. Chebyshev)

## Pacchetti
- Sempre: `ggplot2`
- In alcuni notebook: `RColorBrewer`, `boot`, `MASS`, `polynom`, `orthopolynom`

Installazione (se serve):
```r
install.packages(c("ggplot2","RColorBrewer","boot","MASS","polynom","orthopolynom"))
```


## Nuovi notebook (classificazione logistica)
- **11** – Probabilità di frana e pendenza: regressione logistica (gradi 1–4)
- **12** – Mineralizzazione e arsenico: logistica su log10(As) (lineare vs quadratico)
- **13** – Nitrati e distanza da sorgente: logistica decrescente (gradi 1–3)
- **14** – Presenza fossile e profondità: logistica con massimo interno (polinomio nel logit)
- **15** – Carsismo e profondità: logistica con fattore litologico (curve per gruppo)

## Nota tecnica
Nei grafici con `geom_ribbon()` è stato impostato `inherit.aes = FALSE` e `aes(x = ...)` nel layer della banda, per evitare l’errore “oggetto ... non trovato” durante il knitting.

## Nota tecnica (poly e predict)
Quando si costruiscono modelli in un ciclo con `poly(..., degree = d, ...)`, è importante che il grado non resti un simbolo `d` nel modello: altrimenti `predict()` può fallire con errori del tipo *nmatrix.3 vs nmatrix.6*.
In questi notebook il problema è stato evitato costruendo la formula con `as.formula(paste0(..., d, ...))`, così il grado diventa un numero fisso nel modello.
