# Percorsi e cartella di lavoro
# Commento didattico: Un percorso relativo è interpretato dalla cartella di lavoro, che può essere diversa dalla cartella del notebook.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N06';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

from pathlib import Path
print(Path.cwd())
print(Path("dati/campioni_modulo1.csv").exists())
