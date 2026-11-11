# Controllare prima di dividere
# Commento didattico: Il software non sa che un volume negativo è incompatibile con la densità di un provino. Una condizione impedisce il calcolo non valido.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N04';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

v = 40
if v <= 0:
    raise ValueError("Volume non positivo")
print(107.2 / v)
