"""Vyhodnotenie kroku 3: Bradley–Terry z párových porovnaní, dôvody, plynulosť."""
import json, glob, collections, math, random
import numpy as np

U = {u['id']: u for u in json.load(open('useky.json', encoding='utf-8'))['useky']}
res = []
for f in sorted(glob.glob('slepe/vysledok-pary-*.json')):
    res += json.load(open(f, encoding='utf-8'))
print('porovnaní:', len(res))

kap = sorted({u['kap'] for u in U.values()}, key=lambda c: (int(''.join(ch for ch in c[2:] if ch.isdigit())), c))
idx = {c: i for i, c in enumerate(kap)}

# výhry s váhou istoty; istota 1 = remíza (pol na pol)
wins = []
for r in res:
    a, b = U[r['A']]['kap'], U[r['B']]['kap']
    w = a if r['lahsie'] == 'A' else b
    l = b if w == a else a
    if r['istota'] == 1:
        wins.append((a, b, 0.5)); wins.append((b, a, 0.5))
    else:
        wins.append((w, l, 1.0 if r['istota'] == 2 else 1.5))


def bt(wins, iters=500):
    s = np.ones(len(kap))
    W = np.zeros(len(kap)); N = collections.defaultdict(float)
    for w, l, g in wins:
        W[idx[w]] += g; N[(idx[w], idx[l])] += g; N[(idx[l], idx[w])] += g
    for _ in range(iters):
        new = np.zeros_like(s)
        for i in range(len(kap)):
            den = sum(n / (s[i] + s[j]) for (a, j), n in N.items() if a == i)
            new[i] = (W[i] + 0.5) / (den + 1.0 / (s[i] + 1))  # slabý priorný ťah k 1
        s = new / np.exp(np.mean(np.log(new)))
    return np.log(s)


score = bt(wins)
# bootstrap intervaly
random.seed(1)
boot = []
for _ in range(200):
    smp = [random.choice(res) for _ in res]
    ww = []
    for r in smp:
        a, b = U[r['A']]['kap'], U[r['B']]['kap']
        w = a if r['lahsie'] == 'A' else b
        l = b if w == a else a
        if r['istota'] == 1:
            ww += [(a, b, 0.5), (b, a, 0.5)]
        else:
            ww.append((w, l, 1.0 if r['istota'] == 2 else 1.5))
    boot.append(bt(ww, 150))
boot = np.array(boot)
lo, hi = np.percentile(boot, 10, axis=0), np.percentile(boot, 90, axis=0)

plyn = collections.defaultdict(list)
dov = collections.defaultdict(collections.Counter)
for r in res:
    plyn[U[r['A']]['kap']].append(r['plynulost_A']); plyn[U[r['B']]['kap']].append(r['plynulost_B'])
    harder = r['B'] if r['lahsie'] == 'A' else r['A']
    if r['istota'] >= 2:
        for d in r.get('dovody', []):
            dov[U[harder]['kap']][d] += 1

G = {'ch01', 'ch02', 'ch06', 'ch14'}; B = {'ch36', 'ch37', 'ch38'}
print('%-7s %6s %14s %6s  %s' % ('kap', 'BT', '80% interval', 'plyn.', 'najčastejšie dôvody, keď prehral'))
order = sorted(kap, key=lambda c: -score[idx[c]])
for c in order:
    i = idx[c]
    tag = '+' if c in G else ('-' if c in B else ' ')
    print('%-7s %6.2f  [%5.2f %5.2f] %6.2f  %s' % (tag + c, score[i], lo[i], hi[i], np.mean(plyn[c]), ', '.join('%s %d' % kv for kv in dov[c].most_common(3))))

json.dump(dict(kap=kap, bt=score.tolist(), lo=lo.tolist(), hi=hi.tolist(),
               plyn={c: float(np.mean(v)) for c, v in plyn.items()},
               dovody={c: dict(v) for c, v in dov.items()}),
          open('v3.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
tot = collections.Counter()
for c in dov: tot.update(dov[c])
print('dôvody spolu:', tot.most_common())
