# Raggruppare cambia l’unità della tabella
# Commento didattico: Una sintesi per affioramento produce due righe, ciascuna riassume più provini. Va riportata la numerosità del gruppo.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N11';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

medie = (d.groupby("affioramento",
                   as_index=False)
           ["densita_g_cm3"].mean())
print(medie)
