"""Vyberie úseky výkladu na slepé porovnanie (krok 3) a krátke úseky pre autora (krok 4)."""
import os, re, sys, json, random
sys.path.insert(0, os.path.dirname(__file__))
from parse import parse, sentences, WORD

T, OUT = sys.argv[1], sys.argv[2]
random.seed(20261214)

KAP = ['ch01', 'ch02', 'ch06', 'ch14',                      # dobré
       'ch04', 'ch10', 'ch17', 'ch21', 'ch26', 'ch30', 'ch33',  # stred knihy
       'ch35', 'ch36', 'ch37', 'ch38', 'ch39', 'ch39b', 'ch40', 'ch41', 'ch42']  # koniec


def plain(p):
    p = re.sub(r'\s*\((?:obrázok|obrázky|mapa|tabuľka)~?@[\w:-]+[^)]*\)', '', p)
    p = re.sub(r'(?:obrázok|mapa|tabuľka)~@[\w:-]+', '', p)
    p = re.sub(r'#(?:emph|strong)\[(.*?)\]', r'\1', p)
    p = re.sub(r'\s*@[\w:-]+(\[[^\]]*\])?', '', p)
    p = p.replace('~', ' ').replace('--', '–').replace('_', '').replace('*', '')
    return re.sub(r'\s+', ' ', p).strip()


useky = []
for cid in KAP:
    raw = open(os.path.join(T, 'kapitoly', cid + '.typ'), encoding='utf-8').read()
    # odseky po podkapitolách (surový text, aby sa dali vyčistiť odkazy)
    secs = []
    cur = None
    for x in parse(raw):
        if x[0] == 'h2':
            cur = []
            secs.append(cur)
        elif x[0] == 'p' and cur is not None:
            cur.append(x[1])
    # podkapitoly s aspoň troma odsekmi, bez prvej a poslednej (poučná záverečná)
    kand = [i for i, s in enumerate(secs) if len(s) >= 3 and 0 < i < len(secs) - 1]
    if len(kand) < 2:
        kand = [i for i, s in enumerate(secs) if len(s) >= 2 and i < len(secs) - 1]
    vyber = [kand[len(kand) // 3], kand[(2 * len(kand)) // 3]] if len(kand) >= 2 else kand[:1]
    for k in vyber:
        ps = [plain(p) for p in secs[k]]
        out, n = [], 0
        for p in ps:
            w = len(WORD.findall(p))
            if n and n + w > 650:
                break
            out.append(p)
            n += w
        useky.append(dict(kap=cid, podkap=k + 1, slova=n, text='\n\n'.join(out)))

# krátke úseky pre autora: jeden súvislý odsek (alebo dva krátke) okolo 150 – 220 slov
kratke = []
for u in useky:
    ps = u['text'].split('\n\n')
    best = None
    for i in range(len(ps)):
        t, n = ps[i], len(WORD.findall(ps[i]))
        if n < 140 and i + 1 < len(ps):
            t, n = t + '\n\n' + ps[i + 1], n + len(WORD.findall(ps[i + 1]))
        if 140 <= n <= 240 and (best is None or abs(n - 180) < abs(best[1] - 180)):
            best = (t, n)
    if best:
        kratke.append(dict(kap=u['kap'], podkap=u['podkap'], slova=best[1], text=best[0]))

for u in useky:
    u['id'] = 'U%03d' % random.randint(100, 999)
ids = set()
for u in useky:
    while u['id'] in ids:
        u['id'] = 'U%03d' % random.randint(100, 999)
    ids.add(u['id'])

json.dump(dict(useky=useky, kratke=kratke), open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(len(useky), len(kratke))
for u in useky:
    print(u['id'], u['kap'], u['podkap'], u['slova'])
