"""Vyhodnotenie kroku 2: nadväznosť odsekov a viet po kapitolách."""
import json, sys
import numpy as np

d = json.load(open(sys.argv[1], encoding='utf-8'))
G = ['ch01', 'ch02', 'ch06', 'ch14']
B = ['ch36', 'ch37', 'ch38']

good_tr = [p['k_predch'] for c in G for p in d[c] if 'k_predch' in p]
good_sent = [s for c in G for p in d[c] for s in p['vety']]
good_foc = [p['k_podkap'] for c in G for p in d[c]]
T_tr = np.percentile(good_tr, 10)
T_sent = np.percentile(good_sent, 10)
T_foc = np.percentile(good_foc, 10)
print('prahy (10. percentil dobrých kapitol): prechod %.3f, veta %.3f, zameranie %.3f' % (T_tr, T_sent, T_foc))

rows = []
for c, ps in d.items():
    tr = [p['k_predch'] for p in ps if 'k_predch' in p]
    pp = [p for p in ps if 'k_predpredch' in p]
    sent = [s for p in ps for s in p['vety']]
    foc = [p['k_podkap'] for p in ps]
    rows.append(dict(
        id=c,
        prechod_priemer=np.mean(tr),
        slabe_prechody=100 * np.mean([t < T_tr for t in tr]),
        pingpong=100 * np.mean([p['k_predpredch'] > p['k_predch'] + 0.02 for p in pp]) if pp else 0,
        veta_priemer=np.mean(sent),
        slabe_vety=100 * np.mean([s < T_sent for s in sent]),
        odbocky=100 * np.mean([f < T_foc for f in foc]),
    ))

print('%-7s %8s %8s %8s %8s %8s %8s' % ('id', 'prechod', 'slabé%', 'tam-späť', 'veta', 'slabévety', 'odbočky'))
for r in rows:
    tag = '+' if r['id'] in G else ('-' if r['id'] in B else ' ')
    print('%-7s %8.3f %8.1f %8.1f %8.3f %8.1f %8.1f' % (tag + r['id'], r['prechod_priemer'], r['slabe_prechody'], r['pingpong'], r['veta_priemer'], r['slabe_vety'], r['odbocky']))

json.dump(dict(prahy=dict(prechod=T_tr, veta=T_sent, zameranie=T_foc), rows=rows),
          open(sys.argv[2], 'w', encoding='utf-8'), ensure_ascii=False, indent=1, default=float)
