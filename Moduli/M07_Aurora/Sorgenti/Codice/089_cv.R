# Formule definite nel progetto.
formule <- formule_aurora()
# Stessi fold per tutti i modelli.
cv <- valida_aurora(training, fold,
                   formule)
cv[order(cv$RMSE), ]
scelta <- cv$modello[
  which.min(cv$RMSE)]
