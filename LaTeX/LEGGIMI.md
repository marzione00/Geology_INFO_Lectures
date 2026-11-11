# Sorgenti delle presentazioni

È presente un solo `.tex` per presentazione. Ciascun sorgente contiene il proprio preambolo, le slide numerate nei commenti, i diagrammi TikZ e gli estratti di codice R. Non occorre ricostruire il testo a partire da JSON né includere altri sorgenti TeX.

`Risorse/Figure/` conserva le figure PDF suddivise per modulo; `Risorse/Font/` contiene i caratteri originali e le licenze. `Guide/` contiene il sorgente della guida ai laboratori M05.

Compilazione dalla cartella principale del corso:

```bash
python LaTeX/compila.py M01
python LaTeX/compila.py --tutto
```

I requisiti e le istruzioni per la compilazione manuale sono nel `LEGGIMI.md` principale. Lo script `compila.py` non modifica i sorgenti e non richiede librerie Python aggiuntive.

I listati inclusi nelle slide sono copie didattiche degli estratti in `Laboratori/R/<modulo>/Estratti/`. Quando si modifica un esempio, aggiornare entrambe le copie: la compilazione non riscrive automaticamente il codice inserito nel `.tex`.
