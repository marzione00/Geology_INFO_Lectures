# Filtrare senza alterare il dato grezzo
# Commento didattico: Una maschera seleziona l’affioramento A e una copia esplicita evita modifiche accidentali alla tabella di origine.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N09';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

a = d.loc[d["affioramento"].eq("A")].copy()
print(a[["id", "massa_g", "volume_cm3"]])
