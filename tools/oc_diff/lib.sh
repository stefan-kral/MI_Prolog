# sh tools/oc_diff/lib.sh FROM TO [COUNT]: random calls of builtins (lib.py) in MI and swipl, occurs_check=true:
# the number of queries with different solutions; with KEEP=FILE these are appended to FILE.  Queries where one
# of the two raises an error are counted apart (the errors differ in many harmless ways).
# ONLY=NAME: only queries with that predicate; COR=1: with dif/2 and freeze/2 on some variables.
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; T=${T:-300}
printf ':- use_module(library(%s)).\n' lists between ordsets assoc pairs terms timeout > $D/mi.pl
cat >> $D/mi.pl <<'X'
forall(G, H) :- \+ (G, \+ H).
sum_list(L, S) :- sumlist(L, S).
pairs_keys_values([], [], []).
pairs_keys_values([K-V|T], [K|Ks], [V|Vs]) :- pairs_keys_values(T, Ks, Vs).
pairs_keys([], []).
pairs_keys([K-_|T], [K|Ks]) :- pairs_keys(T, Ks).
pairs_values([], []).
pairs_values([_-V|T], [V|Vs]) :- pairs_values(T, Vs).
X
echo 'limited(G) :- time_out(G, 300, R), ( R == time_out -> throw(timeout) ; true ).' >> $D/mi.pl
printf ':- use_module(library(%s)).\n' lists apply ordsets assoc pairs time > $D/swi.pl
echo 'limited(G) :- catch(call_with_time_limit(0.3, G), time_limit_exceeded, throw(timeout)).' >> $D/swi.pl
for s in $(seq $1 $2); do python3 tools/oc_diff/lib.py $s ${3:-400} $ONLY > $D/q.pl
timeout -k 2 $T $B -noinfo -nologo --goal "set_prolog_flag(occurs_check,true), consult('$D/mi.pl'), consult('$D/q.pl'), run, halt" </dev/null 2>/dev/null | grep '^[0-9][0-9]* ' > $D/m
timeout -k 2 $T swipl -q -g "set_prolog_flag(occurs_check,true),style_check(-singleton),consult('$D/swi.pl'),consult('$D/q.pl'),run,halt" </dev/null 2>/dev/null | grep '^[0-9][0-9]* ' > $D/s
python3 - $D $s "$KEEP" <<'PY'
import sys
D,s,keep=sys.argv[1:4]
rd=lambda f:{l.split(' ',1)[0]:l.rstrip('\n').split(' ',1)[1] for l in open(D+'/'+f,errors='replace')}
m,w=rd('m'),rd('s'); q={l[2:l.index(',')]:l.strip() for l in open(D+'/q.pl') if l.startswith('q(')}
sol=[k for k in q if m.get(k)!=w.get(k) and m.get(k,'').startswith('none') and w.get(k,'').startswith('none')]
err=[k for k in q if m.get(k)!=w.get(k) and k not in sol]
print(s+':',len(m),len(w),'solutions differ',len(sol),'errors differ',len(err))
if keep:
    with open(keep,'a') as f:
        for t,ks in (('SOL',sol),('ERR',err)):
            for k in ks: f.write('%s %s %s\n   MI  %s\n   SWI %s\n'%(t,s,q[k],m.get(k),w.get(k)))
PY
done
