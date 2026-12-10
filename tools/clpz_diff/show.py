#!/usr/bin/env python3
"""show.py DIR [PATTERN]: differing cases with goal, SWI and MI result."""
import sys, re
d = sys.argv[1]; pat = sys.argv[2] if len(sys.argv) > 2 else ''
cases = {m.group(1): l.strip() for l in open(d + '/cases.pl') if (m := re.match(r'case\((\d+),', l))}
def res(f): return {l.split(':', 1)[0]: l.split(':', 1)[1].strip() for l in open(f) if re.match(r'\d+: ', l)}
s, m = res(d + '/swi.res'), res(d + '/mi.res')
for k in sorted(s, key=int):
    if s[k] != m.get(k) and pat in m.get(k, '') + s[k]:
        print(cases[k]); print('  SWI', s[k][:300]); print('  MI ', m.get(k, '?')[:300]); print()
