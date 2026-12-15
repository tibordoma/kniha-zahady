"""Krok 1: povrchové merania čitateľnosti po kapitolách."""
import os, re, sys, json, statistics as st
sys.path.insert(0, os.path.dirname(__file__))
from parse import parse, sentences, WORD

T = sys.argv[1]
main = open(os.path.join(T, 'main.typ'), encoding='utf-8').read()
order = re.findall(r'#include "kapitoly/(ch\w+)\.typ"', main)

STOP = set('''alebo aj ako ale ani až by bol bola boli bolo byť cez čo do ho ich ja je jeho jej ju k ktorá ktoré ktorí ktorý ku len lebo má mal mala mali mu my na nad nie no o od po pod potom pre pred pri s sa si sme so ste svoj ta tak takže tam teda tento ten tie tiež to tom tu tú už v vo však vraj z za že keď kde kým ešte iba ešte všetko ktorej ktorú ktorým ktorých svoje svojej svojho svojou'''.split())


def stems(s):
    return {w.lower()[:5] for w in WORD.findall(s) if len(w) >= 5 and w.lower() not in STOP}


def names(s):
    """Slová s veľkým písmenom okrem prvého slova vety (hrubý odhad vlastných mien)."""
    ws = WORD.findall(s)
    return [w for k, w in enumerate(ws) if k > 0 and w[0].isupper() and len(w) > 1]


rows = []
for cid in order:
    items = parse(open(os.path.join(T, 'kapitoly', cid + '.typ'), encoding='utf-8').read())
    paras = [x[1] for x in items if x[0] == 'p']
    boxes = [x for x in items if x[0] == 'box' and x[1] not in ('uvodna-scena',)]
    figs = sum(1 for x in items if x[0] == 'fig')
    sents = [s for p in paras for s in sentences(p)]
    words = [w for s in sents for w in WORD.findall(s)]
    nw = len(words)
    slen = [len(WORD.findall(s)) for s in sents]
    plen = [len(WORD.findall(p)) for p in paras]
    nums = sum(len(re.findall(r'\d+', s)) for s in sents)
    years = sum(len(re.findall(r'\b1[0-9]{3}\b|\b20[0-9]{2}\b', s)) for s in sents)
    nm = [n for s in sents for n in names(s)]
    distinct = {n[:5] for n in nm}
    paren = sum(s.count('(') for s in sents)
    # súdržnosť: zdieľané kmene medzi susednými vetami v odseku a na prechode odsekov v rámci podkapitoly
    within, across = [], []
    prev_last = None
    for x in items:
        if x[0] in ('h1', 'h2'):
            prev_last = None
            continue
        if x[0] != 'p':
            continue
        ss = sentences(x[1])
        if not ss:
            continue
        for a, b in zip(ss, ss[1:]):
            within.append(1 if stems(a) & stems(b) else 0)
        if prev_last is not None:
            across.append(len(stems(prev_last) & stems(ss[0])) / max(1, min(len(stems(prev_last)), len(stems(ss[0])))))
        prev_last = ss[-1]
    box_words = sum(len(WORD.findall(b[2])) for b in boxes)
    rows.append(dict(
        id=cid, slova=nw, viet=len(sents), odsekov=len(paras),
        dlzka_vety=round(st.mean(slen), 1), dlzka_vety_sd=round(st.pstdev(slen), 1),
        dlhe_vety=round(100 * sum(1 for l in slen if l > 30) / len(slen), 1),
        dlzka_odseku=round(st.mean(plen), 0),
        cisla_na_vetu=round(nums / len(sents), 2), roky_na_vetu=round(years / len(sents), 2),
        mena_na_vetu=round(len(nm) / len(sents), 2),
        rozne_mena_na_1000=round(1000 * len(distinct) / nw, 1),
        zatvorky_na_vetu=round(paren / len(sents), 2),
        ramceky_na_1000=round(1000 * len(boxes) / nw, 2), obrazky_na_1000=round(1000 * figs / nw, 2),
        podiel_ramcekov=round(100 * box_words / (box_words + nw), 1),
        sudrz_vnutri=round(100 * st.mean(within), 1) if within else None,
        sudrz_prechod=round(100 * st.mean(across), 1) if across else None,
    ))

json.dump(rows, open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
