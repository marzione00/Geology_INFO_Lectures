# Mancanti non uguali a zero
# Commento didattico: Una media può essere indefinita in presenza di mancanti. La rimozione dei mancanti è una scelta analitica da dichiarare.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N03';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

import numpy as np
x = np.array([2., np.nan, 4.])
print(np.mean(x))
print(np.nanmean(x))
