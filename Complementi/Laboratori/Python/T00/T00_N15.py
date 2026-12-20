# Default numerici e confronto R–Python
# Commento didattico: Una deviazione standard dipende dal denominatore. Rendiamo esplicita la scelta campionaria o di popolazione.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N15';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

import numpy as np
x = np.array([1, 2, 3])
print(np.std(x, ddof=1))
print(np.std(x, ddof=0))
