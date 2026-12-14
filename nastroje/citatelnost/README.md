# Meranie čitateľnosti kapitol

Skripty k analýze z 2026-12-14 (pozri `wiki/analyzy/citatelnost-2026-12-14.md`). Spúšťajú sa z tohto priečinka a výstupy zapisujú sem:

```
python3 metriky.py ../../typst m1.json        # dĺžky viet a odsekov, mená, čísla, rámčeky
python3 metriky2.py ../../typst m2.json       # jednorazové mená, skoky v čase, prerušenia
python3 metriky3.py ../../typst m3.json       # obsadenie, kontrastné spojky, kľukaté odseky
python3 vektory.py ../../typst v2.json        # nadväznosť odsekov (multilingual-e5-base, ~1 GB)
python3 analyza2.py v2.json a2.json
python3 graf.py                               # citatelnost.png
```

Potrebné balíky: `sentence-transformers` (s `torch` pre CPU) a `matplotlib`. Na graf je potrebné písmo Lato (`fonts-lato`). Dobré a podozrivé kapitoly sú zadané priamo v skriptoch (G a B).
