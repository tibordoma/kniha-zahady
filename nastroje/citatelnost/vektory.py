"""Krok 2: nadväznosť odsekov cez vektory významu (multilingual-e5)."""
import os, re, sys, json
import numpy as np
sys.path.insert(0, os.path.dirname(__file__))
from parse import parse, sentences
from sentence_transformers import SentenceTransformer

T, OUT = sys.argv[1], sys.argv[2]
MODEL = sys.argv[3] if len(sys.argv) > 3 else 'intfloat/multilingual-e5-base'
main = open(os.path.join(T, 'main.typ'), encoding='utf-8').read()
order = re.findall(r'#include "kapitoly/(ch\w+)\.typ"', main)

model = SentenceTransformer(MODEL, device='cpu')

data = {}
for cid in order:
    items = parse(open(os.path.join(T, 'kapitoly', cid + '.typ'), encoding='utf-8').read())
    # odseky výkladu s číslom podkapitoly a informáciou, či medzi nimi stojí rámček/obrázok
    paras = []
    sec = 0
    between = []
    for x in items:
        if x[0] == 'h2':
            sec += 1
        elif x[0] in ('box', 'fig'):
            between.append(x[1] or 'obrázok')
        elif x[0] == 'p' and len(x[1].split()) >= 8:
            paras.append(dict(sec=sec, text=x[1], pred=list(between)))
            between = []
    emb = model.encode(['passage: ' + p['text'] for p in paras], normalize_embeddings=True, batch_size=16)
    # vety: nadväznosť susedných viet v rámci odseku
    sent_sims = []
    for p in paras:
        ss = sentences(p['text'])
        if len(ss) >= 2:
            e = model.encode(['passage: ' + s for s in ss], normalize_embeddings=True, batch_size=32)
            sent_sims.append([float(e[i] @ e[i + 1]) for i in range(len(ss) - 1)])
        else:
            sent_sims.append([])
    # centroid podkapitoly
    secs = sorted({p['sec'] for p in paras})
    cent = {s: emb[[i for i, p in enumerate(paras) if p['sec'] == s]].mean(0) for s in secs}
    for s in cent:
        cent[s] = cent[s] / np.linalg.norm(cent[s])
    out = []
    for i, p in enumerate(paras):
        r = dict(sec=p['sec'], zaciatok=p['text'][:90], pred=p['pred'],
                 k_podkap=float(emb[i] @ cent[p['sec']]), vety=sent_sims[i])
        if i > 0 and paras[i - 1]['sec'] == p['sec']:
            r['k_predch'] = float(emb[i] @ emb[i - 1])
            if i > 1 and paras[i - 2]['sec'] == p['sec']:
                r['k_predpredch'] = float(emb[i] @ emb[i - 2])
        out.append(r)
    data[cid] = out
    print(cid, len(paras), flush=True)

json.dump(data, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False)
