# Audit del campione importato
# Commento didattico: Verifichiamo numero di righe, unicità degli identificativi e validità dei volumi. Sono contratti del caso didattico, non leggi universali.
from pathlib import Path
import os, sys, numpy as np, pandas as pd
import matplotlib.pyplot as plt
from IPython.display import display
root = Path(__file__).resolve().parents[1]
os.chdir(root)
out=root/'risultati'/'T00_N08';out.mkdir(parents=True,exist_ok=True)
d=pd.read_csv(root/'dati/campioni_modulo1.csv')
d['densita_g_cm3']=d.massa_g/d.volume_cm3
medie=d.groupby('affioramento',as_index=False)['densita_g_cm3'].mean()
print('Output:',out)

import numpy as np
assert len(d) == 24
assert d["id"].is_unique
assert np.isfinite(d["volume_cm3"]).all()
assert (d["volume_cm3"] > 0).all()
