import os, re, sys, json, collections
sys.path.insert(0, os.path.dirname(__file__))
from parse import parse, sentences, WORD
from metriky_names import names
T = sys.argv[1]
main = open(os.path.join(T, 'main.typ'), encoding='utf-8').read()
order = re.findall(r'#include "kapitoly/(ch\w+)\.typ"', main)
KONTRAST = re.compile(r'\b(však|ale|no|napriek|predsa|pritom|hoci|zato|naopak|lenže|inak)\b', re.I)
PRIPIS = re.compile(r'\b(vraj|podľa|údajne|zrejme|azda|možno|tvrdil[aiy]?|napísal[aiy]?|uviedol|dodal[aiy]?|priznal[aiy]?)\b', re.I)
rows = []
for cid in order:
    items = parse(open(os.path.join(T, 'kapitoly', cid + '.typ'), encoding='utf-8').read())
    paras = [x[1] for x in items if x[0] == 'p']
    sents = [s for p in paras for s in sentences(p)]
    nw = sum(len(WORD.findall(s)) for s in sents)
    cast = {n[:5] for s in sents for n in names(s)}
    kontr = [len(KONTRAST.findall(s)) for s in sents]
    pripis = [len(PRIPIS.findall(s)) for s in sents]
    # odseky, v ktorých sa myšlienka otočí aspoň trikrát (aspoň tri vety s kontrastom)
    zig = 0
    for p in paras:
        ss = sentences(p)
        if sum(1 for s in ss if KONTRAST.search(s)) >= 3: zig += 1
    rows.append(dict(id=cid, slova=nw, obsadenie=len(cast),
        kontrast_na_vetu=round(sum(kontr)/len(sents), 2),
        pripis_na_vetu=round(sum(pripis)/len(sents), 2),
        klukate_odseky_pct=round(100*zig/len(paras), 1)))
json.dump(rows, open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
G={'ch01','ch02','ch06','ch14'}; B={'ch36','ch37','ch38'}
print('id       slová  obsadenie kontrast pripis kľukaté%')
for x in rows:
    tag='+' if x['id'] in G else ('-' if x['id'] in B else ' ')
    print((tag+x['id']).ljust(8), str(x['slova']).rjust(5), str(x['obsadenie']).rjust(9), str(x['kontrast_na_vetu']).rjust(8), str(x['pripis_na_vetu']).rjust(6), str(x['klukate_odseky_pct']).rjust(8))
