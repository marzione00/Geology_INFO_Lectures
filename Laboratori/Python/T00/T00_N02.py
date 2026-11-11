# Indici e selezioni
# Commento didattico: Python parte da indice 0; R da 1. La selezione di una fetta deve individuare gli stessi elementi, non gli stessi numeri di indice.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N02';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

x = [10, 20, 30, 40]
print(x[0])
print(x[:3])
