# sh tools/io_diff/run.sh WHAT FROM TO [COUNT]: random tests of what goes in and out of the system.
#   write    writeq, write_canonical of random terms with operators: read back they are the same
#   listing  listing/1 of random clauses, loaded again: the same clauses (conjunctions flattened)
#   read     read_from_atom/2 of random texts: the terms that both MI and swipl --traditional read are the same
#            (known: - 1 is the number -1 in MI (6.3.4.1), \+(a, b -> c) is \+((a, b -> c)))
#   number   number_codes/2, number_chars/2, against swipl --traditional
#   db       assert, retract, clause while clauses are running: interpreted = jitted = swipl
#   arith    is/2, comparison: compiled = jitted = called; differences to swipl are counted only
# Prints a line per seed with the number of differences, and up to SHOW (3) of them.
B=${B:-./MI_Pl.opt}; D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; H=$(dirname "$0"); W=$1; N=${4:-300}; S=${SHOW:-3}
mi() { timeout -k 2 ${T:-100} $B -noinfo -nologo --goal "$1, halt" </dev/null 2>/dev/null; }
sw() { timeout -k 2 ${T:-100} swipl $2 -q -g "set_prolog_flag(occurs_check,error),style_check(-singleton),style_check(-discontiguous),$1,halt" </dev/null 2>/dev/null; }
d() { echo "$s $3: $(wc -l < $1) lines, $(diff $1 $2 | grep -c '^<') differ"; diff $1 $2 | grep '^[<>]' | head -$((2*S)) | cut -c1-300; }
cat > $D/rt.pl <<'X'
:- use_module(library(termio)).
rt :- t(K,T), member_(O,[[quoted(true)],[quoted(true),ignore_ops(true)],[quoted(true),numbervars(true)]]),
   write_term_to_atom(A,T,O), atom_concat(A,' .',A2), catch(read_from_atom(A2,T1),E,true),
   write(K), write(' '), ( nonvar(E) -> write(A), write(' '), write(E) ; variant_(T,T1) -> write(ok) ; write(other(A)) ), nl, fail.
rt.
variant_(A,B) :- \+ \+ ( copy_term(A,C), copy_term(B,D), term_variables(C,Vs), term_variables(D,Ws), nvs(Vs,0), nvs(Ws,0), C == D ).
member_(X,[X|_]). member_(X,[_|L]) :- member_(X,L).
X
cat > $D/dump.pl <<'X'
nvs([],_).
nvs(['$v'(N)|Vs],N) :- N1 is N+1, nvs(Vs,N1).
fl(X,X) :- var(X), !.
fl((A,B),C) :- !, fl(A,A1), fl(B,B1), cj(A1,B1,C).
fl((A;B),(C;D)) :- !, fl(A,C), fl(B,D).
fl((A->B),(C->D)) :- !, fl(A,C), fl(B,D).
fl((A*->B),(C*->D)) :- !, fl(A,C), fl(B,D).
fl(X,X).
cj(A,B,(A,B)) :- var(A), !.
cj((A,B),C,(A,D)) :- !, cj(B,C,D).
cj(A,B,(A,B)).
dump :- clause(p(K,A,B),C0), fl(C0,C), T=(p(K,A,B):-C), term_variables(T,Vs), nvs(Vs,0), write_canonical(T), nl, fail.
dump.
X
echo ":- use_module(library(termio)). :- set_prolog_flag(double_quotes,codes)." | sed 's/\. :-/.\n:-/' > $D/m.pl; echo "rd(A,T) :- atom_concat(A,' .',B), read_from_atom(B,T)." >> $D/m.pl
echo "rd(A,T) :- atom_concat(A,' .',B), open_string(B,S), read_term(S,T,[])." > $D/w.pl
for s in $(seq $2 $3); do python3 $H/$W.py $s $N > $D/p.pl; case $W in
write)   mi "consult('$D/p.pl'), consult('$D/rt.pl'), rt" | grep -a '^[0-9][0-9]* ' > $D/i; echo "$s: $(wc -l < $D/i) written, $(grep -avc ' ok$' $D/i) read differently"; grep -av ' ok$' $D/i | head -$S;;
listing) mi "consult('$D/p.pl'), consult('$D/dump.pl'), dump" | grep -a '^:-(p(' > $D/a; mi "consult('$D/p.pl'), write(begin), nl, listing(p/3)" | sed '1,/^begin/d' > $D/q.pl
         mi "consult('$D/q.pl'), consult('$D/dump.pl'), dump" | grep -a '^:-(p(' > $D/b; d $D/a $D/b "listed, loaded";;
read)    mi "consult('$D/m.pl'), consult('$D/p.pl'), run" | grep -a ' ok(' > $D/i; sw "set_prolog_flag(double_quotes,codes),consult('$D/p.pl'),consult('$D/w.pl'),run" --traditional | grep -a ' ok(' > $D/s
         for f in i s; do cut -d' ' -f1 $D/$f | sort > $D/$f.k; done; comm -12 $D/i.k $D/s.k > $D/k
         for f in i s; do awk 'NR==FNR{k[$1]=1;next} $1 in k' $D/k $D/$f > $D/$f.c; done; d $D/i.c $D/s.c "read by both";;
number)  mi "consult('$D/p.pl'), run" | grep -a '^[0-9]' > $D/i; sw "consult('$D/p.pl'),run" --traditional | grep -a '^[0-9]' > $D/s; d $D/i $D/s "MI, SWI";;
db)      mi "consult('$D/p.pl'), run" | grep -a '^[0-9]' > $D/i; mi "consult('$D/p.pl'), jit_all, run" | grep -a '^[0-9]' > $D/j; sw "consult('$D/p.pl'),run" | grep -a '^[0-9]' > $D/s
         d $D/i $D/j "interpreted, jitted"; d $D/i $D/s "MI, SWI";;
arith)   (echo ':- dynamic(p/5).'; cat $D/p.pl) > $D/q.pl; mi "consult('$D/p.pl'), run" | grep '^[0-9]' > $D/i; mi "consult('$D/p.pl'), jit_all, run" | grep '^[0-9]' > $D/j
         mi "consult('$D/q.pl'), rc" | grep '^[0-9]' > $D/c; sw "consult('$D/p.pl'),run" | grep '^[0-9]' > $D/s; d $D/i $D/j "interpreted, jitted"; d $D/i $D/c "compiled, called"
         echo "$s MI, SWI: $(diff $D/i $D/s | grep -c '^<') differ";;
esac; done
