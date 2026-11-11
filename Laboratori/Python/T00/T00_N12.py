# Ripetere con un ciclo
# Commento didattico: Un ciclo rende esplicita la ripetizione dell’operazione. L’indice non è una variabile geologica e non va confuso con un identificativo.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N12';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

masse = [100, 106, 110]
for m in masse:
    print(m / 40)
