"""Rozloží kapitolu knihy na postupnosť prvkov: nadpisy, odseky výkladu, rámčeky, obrázky."""
import re

BOX_SKIP = {'figure', 'mapa', 'obrazky-vedla', 'minitoc', 'block', 'import', 'show', 'text', 'box', 'video'}


def clean(s):
    s = re.sub(r'#text\(size: [^)]*\)\[(.*?)\]', r'\1', s, flags=re.S)
    s = re.sub(r'#(?:emph|strong)\[(.*?)\]', r'\1', s)
    s = re.sub(r'\s*@[\w:-]+', '', s)
    s = re.sub(r'<[\w:-]+>', '', s)
    s = s.replace('~', ' ').replace('--', '–').replace('_', '').replace('*', '')
    s = re.sub(r'\\\s*', ' ', s)
    return re.sub(r'\s+', ' ', s).strip()


def last_bracket(raw):
    depth = 0; start = None; last = ''
    for i, ch in enumerate(raw):
        if ch == '[':
            if depth == 0: start = i
            depth += 1
        elif ch == ']':
            depth -= 1
            if depth == 0 and start is not None: last = raw[start + 1:i]
    return last


def parse(text):
    """Vráti zoznam (druh, údaj): ('h1', t), ('h2', t), ('p', t), ('box', meno, t), ('fig', None)."""
    items = []
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        ln = lines[i]
        m = re.match(r'#([a-z][\w-]*)', ln)
        if m:
            name = m.group(1)
            raw = [ln]
            depth = sum(ln.count(c) for c in '[(') - sum(ln.count(c) for c in '])')
            while depth > 0 and i + 1 < len(lines):
                i += 1
                raw.append(lines[i])
                depth += sum(lines[i].count(c) for c in '[(') - sum(lines[i].count(c) for c in '])')
            raw = '\n'.join(raw)
            if name in ('figure', 'mapa', 'obrazky-vedla'):
                items.append(('fig', None))
            elif name == 'block' and '#' in raw[6:]:
                inner = re.search(r'#([a-z][\w-]*)\[', raw)
                items.append(('box', inner.group(1) if inner else 'block', clean(last_bracket(raw))))
            elif name not in BOX_SKIP:
                items.append(('box', name, clean(last_bracket(raw))))
        elif ln.startswith('='):
            lvl = len(ln) - len(ln.lstrip('='))
            items.append(('h%d' % lvl, ln.lstrip('= ').strip()))
        elif ln.strip() and not ln.startswith('//') and not ln.startswith(')'):
            items.append(('p', clean(ln)))
        i += 1
    return items


SENT = re.compile(r'(?<=[.!?…“])\s+(?=[A-ZÁÄČĎÉÍĹĽŇÓÔŔŠŤÚÝŽ„(0-9])')


def sentences(p):
    return [s for s in SENT.split(p) if len(s.split()) >= 2]


WORD = re.compile(r"[A-Za-zÁÄČĎÉÍĹĽŇÓÔŔŠŤÚÝŽáäčďéíĺľňóôŕšťúýž'’-]+")
