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

def obj_expr(r, vs, depth=2):
    if depth <= 0 or r.random() < 0.3:
        return r.choice(vs) if r.random() < 0.8 else str(r.randint(-3, 3))
    op = r.choice(['+', '-', '*', 'abs', 'min', 'max'])
    a = obj_expr(r, vs, depth - 1)
    if op == 'abs':
        return f"abs({a})"
    b = obj_expr(r, vs, depth - 1)
    if op in ('min', 'max'):
        return f"{op}({a},{b})"
    return f"({a}) {op} ({b})"

def case2(r, i):
    """Mix v2: interleaved aliasing/binding steps, optimisation, residuals."""
    n = r.randint(2, 5)
    vs = ["X", "Y", "Z", "W", "V"][:n]
    mode = r.choice(['label', 'label', 'opt', 'resid'])
    parts = []
    for v in vs:
        lo = r.randint(-3, 2)
        hi = lo + r.randint(1, 5)
        d = f"{lo} .. {hi}"
        if r.random() < 0.2:
            d += f" \\/ {hi + 2} .. {hi + r.randint(2, 4)}"
        parts.append(f"{v} in {d}")
    for _ in range(r.randint(1, 4)):
        k = r.choice(['arith', 'arith', 'reif', 'global'])
        if k == 'arith':
            parts.append(rel(r, vs, False))
        elif k == 'reif':
            c = reif(r, vs, False)
            while c in ('0', '1'):
                c = reif(r, vs, False)
            parts.append(c)
        else:
            parts.append(global_c(r, vs))
    r.shuffle(parts)
    # steps: aliasing, binding, late domain restriction / disequality
    for _ in range(r.randint(1, 3)):
        k = r.choice(['alias', 'alias', 'bind', 'dom', 'neq'])
        a, b = r.sample(vs, 2)
        if k == 'alias':
            st = f"{a} = {b}"
        elif k == 'bind':
            st = f"{a} = {r.randint(-2, 4)}"
        elif k == 'dom':
            lo = r.randint(-3, 2)
            st = f"{a} in {lo} .. {lo + r.randint(1, 5)}"
        else:
            st = f"{a} #\\= {r.randint(-2, 4)}"
        parts.insert(r.randint(1, len(parts)), st)
    goal = ", ".join(parts)
    extra = []
    if "B #<==>" in goal:
        extra.append("B")
    if "zcompare(O" in goal:
        extra.append("O")
    allv = "[" + ",".join(vs + extra) + "]"
    lab = "[" + ",".join(vs + [e for e in extra if e == "B"]) + "]"
    if mode == 'opt':
        opt = f"[{r.choice(['min', 'max'])}({obj_expr(r, vs)})" + r.choice(['', ',ff', ',down']) + "]"
    else:
        opt = r.choice(['[]', '[ff]', '[ffc]', '[min]', '[max]', '[down]', '[bisect]',
                        '[leftmost,up,step]', '[enum]'])
    return f"case({i}, {allv}, {lab}, {opt}, ({goal}), {mode})."

def global3(r, vs):
    """Heavier global constraints over (some of) vs."""
    L = "[" + ",".join(vs) + "]"
    k = r.choice(['cumulative', 'disjoint2', 'automaton', 'chain', 'gcc3', 'serialized',
                  'element', 'circuit', 'lex', 'sumvar'])
    if k == 'cumulative':
        ts = [f"task({v},{r.randint(1, 3)},_,{r.randint(1, 2)},{j})" for j, v in enumerate(vs[:3])]
        return f"cumulative([{','.join(ts)}], [limit({r.randint(1, 3)})])"
    if k == 'disjoint2':
        a, b = r.sample(vs, 2)
        return f"disjoint2([r({a},{r.randint(1, 2)},0,1), r({b},{r.randint(1, 2)},0,1)])"
    if k == 'automaton':
        # a small DFA over 0..2: no two consecutive equal values / ends in 1, etc.
        dfa = r.choice([
            "[source(a),sink(a),sink(b)], [arc(a,0,a),arc(a,1,b),arc(b,0,a),arc(b,2,b)]",
            "[source(s),sink(t)], [arc(s,0,s),arc(s,1,t),arc(t,1,t),arc(t,2,s)]",
            "[source(p),sink(p)], [arc(p,0,q),arc(q,1,p),arc(p,2,p)]"])
        return f"automaton({L}, {dfa})"
    if k == 'chain':
        return f"xchain({L}, {r.choice(['#<', '#=<', '#>', '#>=', '#='])})"
    if k == 'gcc3':
        ks = sorted(set(r.randint(-1, 3) for _ in range(r.randint(1, 3))))
        return (f"global_cardinality({L}, [{','.join(f'{k_}-{r.choice(vs)}' for k_ in ks)}], "
                f"[consistency({r.choice(['value', 'value'])})])")
    if k == 'serialized':
        a, b = r.sample(vs, 2)
        return f"serialized([{a},{b}], [{r.randint(1, 3)},{r.randint(1, 3)}])"
    if k == 'element':
        lst = ",".join(r.choice(vs + [str(r.randint(-2, 4))]) for _ in range(r.randint(2, 5)))
        return f"element({r.choice(vs)}, [{lst}], {r.choice(vs)})"
    if k == 'circuit':
        return f"circuit({L})"
    if k == 'lex':
        a = vs[:len(vs) // 2] or vs[:1]
        b = vs[len(vs) - len(a):]
        c = [r.choice(vs) for _ in a]
        return f"lex_chain([[{','.join(a)}],[{','.join(b)}],[{','.join(c)}]])"
    return f"sum({L}, #=, {r.choice(vs)})"

def case3(r, i):
    """Mix v3: global constraints, freeze/dif on the same variables, findall copies."""
    n = r.randint(2, 5)
    vs = ["X", "Y", "Z", "W", "V"][:n]
    mode = r.choice(['label', 'label', 'fcopy', 'resid'])
    parts = []
    for v in vs:
        lo = r.randint(-2, 1)
        parts.append(f"{v} in {lo} .. {lo + r.randint(1, 4)}")
    for _ in range(r.randint(1, 3)):
        k = r.choice(['global3', 'global3', 'arith', 'reif'])
        if k == 'global3':
            parts.append(global3(r, vs))
        elif k == 'arith':
            parts.append(rel(r, vs, False))
        else:
            c = reif(r, vs, False)
            while c in ('0', '1'):
                c = reif(r, vs, False)
            parts.append(c)
    r.shuffle(parts)
    for _ in range(r.randint(0, 3)):
        k = r.choice(['alias', 'bind', 'freeze', 'dif', 'freeze2'])
        a, b = r.sample(vs, 2)
        if k == 'alias':
            st = f"{a} = {b}"
        elif k == 'bind':
            st = f"{a} = {r.randint(-1, 3)}"
        elif k == 'freeze':
            st = f"freeze({a}, {b} #\\= {a})"
        elif k == 'freeze2':
            st = f"freeze({a}, ({a} > 0 -> {b} #> 0 ; true))"
        else:
            st = f"dif({a}, {b})"
        parts.insert(r.randint(0, len(parts)), st)
    goal = ", ".join(parts)
    extra = []
    if "B #<==>" in goal:
        extra.append("B")
    allv = "[" + ",".join(vs + extra) + "]"
    lab = allv
    opt = r.choice(['[]', '[ff]', '[ffc]', '[min]', '[max]', '[down]', '[bisect]',
                    '[leftmost,up,step]', '[enum]'])
    return f"case({i}, {allv}, {lab}, {opt}, ({goal}), {mode})."

def case4(r, i):
    """Mix v4: infinite and half-infinite domains, propagation only."""
    n = r.randint(2, 4)
    vs = ["X", "Y", "Z", "W"][:n]
    parts = []
    for v in vs:
        k = r.choice(['none', 'ge', 'le', 'fin', 'hole'])
        c = r.randint(-3, 3)
        if k == 'ge':
            parts.append(f"{v} #>= {c}")
        elif k == 'le':
            parts.append(f"{v} in inf .. {c}")
        elif k == 'fin':
            parts.append(f"{v} in {c} .. {c + r.randint(0, 4)}")
        elif k == 'hole':
            parts.append(f"{v} #\\= {c}")
    for _ in range(r.randint(1, 3)):
        k = r.choice(['arith', 'arith', 'reif', 'global', 'global3'])
        if k == 'arith':
            parts.append(rel(r, vs, False))
        elif k == 'reif':
            c = reif(r, vs, False)
            while c in ('0', '1'):
                c = reif(r, vs, False)
            parts.append(c)
        elif k == 'global':
            g = global_c(r, vs)
            if not g.startswith('circuit'):      # needs finite domains
                parts.append(g)
        else:
            g = global3(r, vs)
            if not g.startswith(('circuit', 'automaton')):
                parts.append(g)
    r.shuffle(parts)
    goal = ", ".join(parts) if parts else "true"
    extra = []
    if "B #<==>" in goal:
        extra.append("B")
    if "zcompare(O" in goal:
        extra.append("O")
    allv = "[" + ",".join(vs + extra) + "]"
    return f"case({i}, {allv}, {allv}, [], ({goal}), prop)."

# ---- v5 ------------------------------------------------------------------
def a_lst(r, vs, lo, hi):
    return [r.choice(vs) for _ in range(r.randint(lo, hi))]

def a_L(xs):
    return "[" + ",".join(xs) + "]"

def alias_c(r, vs):
    k = r.choice(['tuples', 'serialized', 'cumulative', 'element', 'gcc', 'alldist',
                  'alldiff', 'circuit', 'lex', 'scalar', 'sum', 'disjoint2', 'automaton',
                  'plus', 'times', 'minmax', 'absmod', 'reif'])
    a = r.choice(vs); b = r.choice(vs); c = r.choice(vs)
    if k == 'tuples':
        xs = a_lst(r, vs, 2, 3)
        ts = ",".join(a_L([str(r.randint(-1, 3)) for _ in xs]) for _ in range(r.randint(1, 5)))
        return f"tuples_in([{a_L(xs)}], [{ts}])"
    if k == 'serialized':
        xs = a_lst(r, vs, 2, 3)
        return f"serialized({a_L(xs)}, {a_L([str(r.randint(0, 2)) for _ in xs])})"
    if k == 'cumulative':
        xs = a_lst(r, vs, 2, 3)
        ts = [f"task({x},{r.randint(1, 2)},_,{r.randint(1, 2)},{j})" for j, x in enumerate(xs)]
        return f"cumulative({a_L(ts)}, [limit({r.randint(1, 3)})])"
    if k == 'element':
        xs = [r.choice(vs + [str(r.randint(-2, 4))]) for _ in range(r.randint(1, 4))]
        return f"element({a}, {a_L(xs)}, {b})"
    if k == 'gcc':
        xs = a_lst(r, vs, 2, 4)
        ks = sorted(set(r.randint(-1, 3) for _ in range(r.randint(1, 3))))
        return f"global_cardinality({a_L(xs)}, [{','.join(f'{k_}-{r.choice(vs)}' for k_ in ks)}])"
    if k == 'alldist':
        return f"all_distinct({a_L(a_lst(r, vs, 2, 4))})"
    if k == 'alldiff':
        return f"all_different({a_L(a_lst(r, vs, 2, 4))})"
    if k == 'circuit':
        return f"circuit({a_L(a_lst(r, vs, 2, 4))})"
    if k == 'lex':
        n = r.randint(1, 3)
        return f"lex_chain([{a_L(a_lst(r, vs, n, n))},{a_L(a_lst(r, vs, n, n))}])"
    if k == 'scalar':
        xs = a_lst(r, vs, 2, 4)
        cs = [str(r.randint(-3, 3)) for _ in xs]
        return f"scalar_product({a_L(cs)}, {a_L(xs)}, {r.choice(['#=', '#\\=', '#=<', '#>='])}, {r.randint(-4, 6)})"
    if k == 'sum':
        return f"sum({a_L(a_lst(r, vs, 2, 4))}, {r.choice(['#=', '#\\=', '#<'])}, {c})"
    if k == 'disjoint2':
        return f"disjoint2([r({a},{r.randint(1, 2)},0,1), r({b},{r.randint(1, 2)},0,1)])"
    if k == 'automaton':
        return (f"automaton({a_L(a_lst(r, vs, 2, 4))}, [source(s),sink(t)], "
                "[arc(s,0,s),arc(s,1,t),arc(t,1,t),arc(t,2,s)])")
    if k == 'plus':
        return r.choice([f"{a} + {b} #= {c}", f"{a} - {b} #= {c}", f"{a} + {a} #= {b}"])
    if k == 'times':
        return r.choice([f"{a} * {b} #= {c}", f"{a} * {a} #= {b}", f"{a} * {b} #= {a}",
                         f"{a} ^ {r.randint(1, 3)} #= {b}"])
    if k == 'minmax':
        return f"{r.choice(['max', 'min'])}({a},{b}) #= {c}"
    if k == 'absmod':
        return r.choice([f"abs({a}) #= {b}", f"{a} mod {r.choice(['2', b])} #= {c}",
                         f"{a} // {r.choice(['2', b])} #= {c}", f"abs({a} - {b}) #\\= {c}"])
    return f"B #<==> ({a} #= {b}), B #==> ({b} #< {c})"

def case5(r, i):
    """Mix v5: aliasing -- the same variable several times in one constraint
    (tuples_in, serialized, cumulative, circuit, X*X, max(X,X), gcc counts,
    ...), and two variables unified after posting."""
    n = r.randint(1, 3)
    vs = ["X", "Y", "Z"][:n]
    mode = 'label' if r.random() < 0.7 else 'prop'
    parts = []
    for v in vs:
        if mode == 'label' or r.random() < 0.8:
            lo = r.randint(-2, 1); parts.append(f"{v} in {lo} .. {lo + r.randint(0, 4)}")
    for _ in range(r.randint(1, 3)):
        parts.append(alias_c(r, vs))
    if n > 1 and r.random() < 0.3:
        x, y = r.sample(vs, 2)
        parts.append(f"{x} = {y}")
    goal = ", ".join(parts)
    extra = ["B"] if "B #<==>" in goal else []
    allv = a_L(vs + extra)
    return f"case({i}, {allv}, {allv}, [], ({goal}), {mode})."

def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    mix = sys.argv[4] if len(sys.argv) > 4 else 'v1'
    r = random.Random(seed)
    with open(sys.argv[3] if len(sys.argv) > 3 else "cases.pl", "w") as f:
        for i in range(count):
            f.write({'v2': case2, 'v3': case3, 'v4': case4, 'v5': case5}.get(mix, case)(r, i) + "\n")

main()
