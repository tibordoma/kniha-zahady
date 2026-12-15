import os, re, sys, json, collections
sys.path.insert(0, os.path.dirname(__file__))
from parse import parse, sentences, WORD
from metriky_names import names
T = sys.argv[1]
main = open(os.path.join(T, 'main.typ'), encoding='utf-8').read()
order = re.findall(r'#include "kapitoly/(ch\w+)\.typ"', main)
rows = []
for cid in order:
    items = parse(open(os.path.join(T, 'kapitoly', cid + '.typ'), encoding='utf-8').read())
    paras = [x[1] for x in items if x[0] == 'p']
    nw = sum(len(WORD.findall(p)) for p in paras)
    cnt = collections.Counter(n[:5] for p in paras for s in sentences(p) for n in names(s))
    once = sum(1 for k, v in cnt.items() if v == 1)
    # skoky v čase: prvý rok v odseku, porovnanie so susedným odsekom v tej istej podkapitole
    back = 0; jumps = 0; prev = None
    inter = 0; seen_p = False
    for x in items:
        if x[0] in ('h1', 'h2'):
            prev = None; seen_p = False; pending = False
            continue
        if x[0] in ('box', 'fig') and seen_p:
            pending = True
            continue
        if x[0] != 'p':
            continue
        if seen_p and locals().get('pending'):
            inter += 1
        pending = False; seen_p = True
        ys = [int(y) for y in re.findall(r'\b(1[0-9]{3}|20[0-2][0-9])\b', x[1])]
        if ys:
            if prev is not None:
                if ys[0] < prev - 10: back += 1
                if abs(ys[0] - prev) > 30: jumps += 1
            prev = ys[-1]
    rows.append(dict(id=cid, jednorazove_mena_1000=round(1000 * once / nw, 1),
                     casove_skoky_dozadu_1000=round(1000 * back / nw, 2),
                     velke_casove_skoky_1000=round(1000 * jumps / nw, 2),
                     prerusenia_v_podkap_1000=round(1000 * inter / nw, 2)))
json.dump(rows, open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
