#!/usr/bin/env python3
"""Random differential tests: library(clpz) under MI vs. SWI-Prolog's clpfd.

gen.py SEED COUNT  ->  writes cases.pl (one fact case(Id, Vars, Goal, Mode)).
Mode = label: all solutions of labeling the vars (sorted);
       prop:  post only, report the domains (fd_dom/2) or failure.
"""
import random, sys

BIG = 2**62            # 4611686018427387904 = max_int+1 on 64-bit OCaml

def rnd_int(r, big):
    if big and r.random() < 0.5:
        return r.choice([BIG - 2, BIG - 1, BIG, BIG + 1, -BIG, -BIG - 1, 2**64, -(2**63)])
    return r.randint(-4, 5)

def expr(r, vs, depth, big):
    if depth <= 0 or r.random() < 0.3:
        return r.choice(vs) if r.random() < 0.7 else str(rnd_int(r, big))
    op = r.choice(['+', '-', '*', '+', '-', '*', 'abs', 'min', 'max',
                   'mod', 'rem', '//', 'div', '^', '-u'])
    a = expr(r, vs, depth - 1, big)
    if op == 'abs':
        return f"abs({a})"
    if op == '-u':
        return f"-({a})"
    if op in ('min', 'max'):
        return f"{op}({a},{expr(r, vs, depth - 1, big)})"
    if op == '^':
        return f"({a})^{r.randint(0, 3)}"
    b = expr(r, vs, depth - 1, big)
    return f"({a}) {op} ({b})"

RELS = ['#=', '#\\=', '#<', '#>', '#=<', '#>=']

def rel(r, vs, big):
    return f"{expr(r, vs, 2, big)} {r.choice(RELS)} {expr(r, vs, 2, big)}"

def reif(r, vs, big, depth=2):
    if depth <= 0 or r.random() < 0.35:
        if r.random() < 0.15:
            return r.choice(['0', '1'])
        return f"({rel(r, vs, big)})"
    k = r.choice(['#<==>', '#==>', '#<==', '#\\/', '#/\\', '#\\', 'not', 'B'])
    if k == 'not':
        return f"(#\\ {reif(r, vs, big, depth - 1)})"
    if k == 'B':   # boolean variable among the problem vars
        return f"(B #<==> {reif(r, vs, big, depth - 1)})"
    return f"({reif(r, vs, big, depth - 1)} {k} {reif(r, vs, big, depth - 1)})"

def global_c(r, vs):
    L = "[" + ",".join(vs) + "]"
    k = r.choice(['element', 'circuit', 'zcompare', 'alldiff', 'alldist',
                  'sum', 'scalar', 'tuples', 'lex', 'gcc'])
    if k == 'element':
        lst = ",".join(r.choice(vs + [str(r.randint(-2, 4))]) for _ in range(r.randint(1, 4)))
        return f"element({r.choice(vs)}, [{lst}], {r.choice(vs)})"
    if k == 'circuit':
        return f"circuit({L})"
    if k == 'zcompare':
        return f"zcompare(O, {r.choice(vs)}, {r.choice(vs + [str(r.randint(-3, 3))])})"
    if k == 'alldiff':
        return f"all_different({L})"
    if k == 'alldist':
        return f"all_distinct({L})"
    if k == 'sum':
        return f"sum({L}, {r.choice(RELS)}, {r.randint(-3, 8)})"
    if k == 'scalar':
        cs = ",".join(str(r.randint(-3, 3)) for _ in vs)
        return f"scalar_product([{cs}], {L}, {r.choice(RELS)}, {r.randint(-5, 8)})"
    if k == 'tuples':
        ts = ",".join("[" + ",".join(str(r.randint(-1, 3)) for _ in vs) + "]"
                      for _ in range(r.randint(1, 5)))
        return f"tuples_in([{L}], [{ts}])"
    if k == 'lex':
        a = vs[:len(vs) // 2] or vs[:1]
        b = vs[len(vs) - len(a):]
        return f"lex_chain([[{','.join(a)}],[{','.join(b)}]])"
    if k == 'gcc':
        ks = sorted(set(r.randint(-1, 3) for _ in range(r.randint(1, 3))))
        return f"global_cardinality({L}, [{','.join(f'{k_}-{r.choice(vs)}' for k_ in ks)}])"

def case(r, i):
    n = r.randint(1, 4)
    vs = ["X", "Y", "Z", "W"][:n]
    big = r.random() < 0.12
    mode = 'label' if r.random() < 0.8 else 'prop'
    parts = []
    # domains
    for v in vs:
        if big:
            lo = r.choice([BIG - 3, -BIG - 2, 2**64 - 1, r.randint(-3, 0)])
            parts.append(f"{v} in {lo} .. {lo + r.randint(0, 5)}")
        elif mode == 'label' or r.random() < 0.7:
            lo = r.randint(-3, 2)
            hi = lo + r.randint(0, 5)
            d = f"{lo} .. {hi}"
            if r.random() < 0.2:
                d += f" \\/ {hi + 2} .. {hi + r.randint(2, 4)}"
            parts.append(f"{v} in {d}")
    kinds = r.choice(['arith', 'reif', 'global', 'mix'])
    for _ in range(r.randint(1, 3)):
        k = kinds if kinds != 'mix' else r.choice(['arith', 'reif', 'global'])
        if k == 'arith':
            parts.append(rel(r, vs, big))
        elif k == 'reif':
            c = reif(r, vs, big)
            while c in ('0', '1'):
                c = reif(r, vs, big)
            parts.append(c)
        else:
            parts.append(global_c(r, vs))
    extra = []
    goal = ", ".join(parts)
    if "B #<==>" in goal:
        extra.append("B")
    if "zcompare(O" in goal:
        extra.append("O")
    if r.random() < 0.3 and mode == 'label':
        r.shuffle(parts)        # post order matters for propagation, not answers
        goal = ", ".join(parts)
    allv = "[" + ",".join(vs + extra) + "]"
    lab = "[" + ",".join(vs + [e for e in extra if e == "B"]) + "]"
    opt = r.choice(['[]', '[ff]', '[ffc]', '[min]', '[max]', '[down]', '[bisect]',
                    '[leftmost,up,step]', '[enum]'])
    return f"case({i}, {allv}, {lab}, {opt}, ({goal}), {mode})."

def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    r = random.Random(seed)
    with open(sys.argv[3] if len(sys.argv) > 3 else "cases.pl", "w") as f:
        for i in range(count):
            f.write(case(r, i) + "\n")

main()
