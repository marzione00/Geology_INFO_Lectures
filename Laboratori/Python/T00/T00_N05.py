# Scrivere una funzione riutilizzabile
# Commento didattico: La funzione densità separa input, controllo e risultato. La medesima regola può essere applicata a più provini.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N05';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

def densita(m, v):
    if v <= 0:
        raise ValueError("Controllare v")
    return m / v

print(densita(107.2, 40))
