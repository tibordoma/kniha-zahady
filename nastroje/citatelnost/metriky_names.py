from parse import WORD
def names(s):
    """Slová s veľkým písmenom okrem prvého slova vety (hrubý odhad vlastných mien)."""
    ws = WORD.findall(s)
    return [w for k, w in enumerate(ws) if k > 0 and w[0].isupper() and len(w) > 1]


