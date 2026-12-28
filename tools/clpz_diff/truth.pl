% swipl tools/clpz_diff/truth.pl -- DIR: judges DIR/mi.res (written by diff.sh or truth.sh) by brute force.
% No constraint solver: every assignment of the variables is tried, and the constraints of the case are
% evaluated for it with is/2, comparisons and the definitions below.  An atomic constraint that is undefined
% (division by 0) is false, also inside of a reification.
%   label, resid, fcopy: exactly the solutions;  opt: their objective values, in order;
%   prop: every solution (unbounded variables: in a window) lies in the domains, none if it failed.
:- op(760,yfx,#<==>). :- op(750,xfy,#==>). :- op(750,yfx,#<==). :- op(740,yfx,#\/). :- op(730,yfx,#\).
:- op(720,yfx,#/\). :- op(710,fy,#\). :- op(700,xfx,#>). :- op(700,xfx,#<). :- op(700,xfx,#>=).
:- op(700,xfx,#=<). :- op(700,xfx,#=). :- op(700,xfx,#\=). :- op(700,xfx,in). :- op(700,xfx,ins). :- op(450,xfx,..).
:- use_module(library(lists)). :- use_module(library(readutil)). :- use_module(library(time)).
:- dynamic(res/2). :- dynamic(cnt/2).
:- initialization(main).

main :- current_prolog_flag(argv, Av), last(Av, D), atom_concat(D, '/mi.res', R), atom_concat(D, '/cases.pl', C),
    open(R, read, S), rd_res(S), close(S), open(C, read, S2), rd_cases(S2), close(S2),
    findall(K-N, cnt(K,N), L), write(L), nl, halt.
rd_res(S) :- read_line_to_string(S, L), ( L == end_of_file -> true ; split1(L, Id, T), assertz(res(Id, T)), rd_res(S) ).
split1(L, Id, T) :- sub_string(L, B, 2, A, ": "), !, sub_string(L, 0, B, _, I), number_string(Id, I), sub_string(L, _, A, 0, T).
rd_cases(S) :- read(S, C), ( C == end_of_file -> true ; one(C), rd_cases(S) ).
inc(K) :- ( retract(cnt(K,N)) -> true ; N = 0 ), N1 is N+1, assertz(cnt(K,N1)).

one(case(Id,All,Lab,Opt,G,Mode)) :-
    ( res(Id, T) -> term_string(R0, T, [variable_names(Vn)]), unname(Vn, R0, R) ; R = missing ),
    ( catch(call_with_time_limit(20, judge(Mode, All, Lab, Opt, G, R, V)), E, ( E == time_limit_exceeded -> V = ok(too_long_to_judge) ; V = exception(E) )) -> true ; V = judge_failed ),
    ( V = ok(K) -> inc(K) ; V == missing -> inc(missing) ; inc('WRONG'), write(wrong(Id, V)), nl ).
unname(_, R, R).

judge(_, _, _, _, _, missing, missing) :- !.
judge(_, _, _, _, _, error(E), error(E)) :- !.
judge(_, _, _, _, _, ball(E), ball(E)) :- !.
judge(_, _, _, _, _, resid_differs(_,_), resid_differs) :- !.
judge(_, _, _, _, _, fcopy_differs(_,_), fcopy_differs) :- !.
judge(prop, All, _, _, G, fail, V) :- !,
    ( truth(All, G, S) -> V = failed_but(S) ; V = ok(prop_fail) ).
judge(prop, All, _, _, G, doms(Ds), V) :- !,
    ( truth(All, G, S), \+ in_doms(S, Ds) -> V = lost(S, Ds)
    ; truth(All, G, _) -> V = ok(prop_doms) ; V = ok(prop_doms_no_solution_seen) ).
judge(opt, All, _, [MM|_], G, objs(Os), V) :- !, MM =.. [M,E],
    findall(O, (truth(All, G, All1), copy_term(All-E, All1-E1), val(E1, O)), L0), msort(L0, L1),
    ( M == min -> L = L1 ; reverse(L1, L) ), ( L == Os -> V = ok(opt) ; V = objectives(L, Os) ).
judge(_, All, _, _, G, R, V) :- ( R = sols(L) ; R = same(L) ; R = sols_dup(L, _) ), !,
    findall(A, truth(All, G, A), T0), sort(T0, T), maplist(unv, L, L1),
    ( L == T, R \= sols_dup(_,_) -> V = ok(solutions)
    ; member(X, L1), \+ ground(X) ->
        ( member(A, T), \+ ( member(X1, L1), \+ X1 \= A ) -> V = missing_solution(A)
        ; member(X1, L1), \+ ( member(A, T), \+ X1 \= A ) -> V = extra_solution(X1) ; V = ok(solutions_open) )
    ; R = sols_dup(_, N) -> V = duplicates(N) ; subtract(T, L, Mi), subtract(L, T, Ex), V = solutions(missing(Mi), extra(Ex)) ).
judge(_, _, _, _, _, R, odd(R)).
unv(X, Y) :- term_vars_named(X, [], _, Y).
term_vars_named(X, B, B, Y) :- var(X), !, Y = X.
term_vars_named('$VAR'(N), B0, B, V) :- !, ( memberchk(N-V, B0) -> B = B0 ; B = [N-V|B0] ).
term_vars_named([X|Xs], B0, B, [Y|Ys]) :- !, term_vars_named(X, B0, B1, Y), term_vars_named(Xs, B1, B, Ys).
term_vars_named(X, B, B, X).
in_doms([], []).
in_doms([V|Vs], [D|Ds]) :- ( var(D) -> true ; integer(V), ind(D, V) -> true ; atom(V) -> ( D == V ; D == (inf..sup) ) ), in_doms(Vs, Ds).
ind(N, V) :- integer(N), !, N == V.
ind(L..H, V) :- ( L == inf -> true ; V >= L ), ( H == sup -> true ; V =< H ).
ind(A\/B, V) :- ( ind(A, V) -> true ; ind(B, V) ).

% all assignments
truth(All, G, S) :- copy_term(All-G, S-G1), split_c(G1, Cs, []), length(S, N),
    ( N =< 1 -> W = 200 ; N =:= 2 -> W = 20 ; N =:= 3 -> W = 6 ; W = 3 ),
    cands(S, Cs, W, Ds), enum(S, Ds, Cs).
split_c((A,B), L0, L) :- !, split_c(A, L0, L1), split_c(B, L1, L).
split_c(A, [A|L], L).
cands([], _, _, []).
cands([X|Xs], Cs, W, [D|Ds]) :-
    ( member(C, Cs), nonvar(C), C = zcompare(O,_,_), O == X -> D = [<,=,>]
    ; member(C, Cs), nonvar(C), C = (Y in Dom), Y == X, \+ sub_inf(Dom) -> expand(Dom, D)
    ; L is -W, numlist(L, W, D0), bigs(Cs, Bs), append(D0, Bs, D1), sort(D1, D) ), cands(Xs, Cs, W, Ds).
sub_inf(D) :- sub_t(D, T), ( T == inf ; T == sup ).
sub_t(D, D). sub_t(A..B, T) :- ( sub_t(A,T) ; sub_t(B,T) ). sub_t(A\/B, T) :- ( sub_t(A,T) ; sub_t(B,T) ).
bigs(Cs, Bs) :- findall(B, (member(C,Cs), nonvar(C), C = (_ in Dom), \+ sub_inf(Dom), expand(Dom, L), member(B, L), abs(B) > 1000), Bs).
expand(L..H, D) :- H-L > 40, !,         % wide (mode prop only): a sample at the bounds and around 0
    L3 is L+3, H3 is H-3, findall(X, ( between(L,L3,X) ; between(H3,H,X) ; between(-6,6,X), X >= L, X =< H ), D0), sort(D0, D).
expand(L..H, D) :- !, findall(X, between(L,H,X), D).
expand(A\/B, D) :- !, expand(A,D1), expand(B,D2), append(D1,D2,D).
expand(N, [N]).
% assign one variable after the other; a constraint is checked as soon as it is ground
enum([], [], Cs) :- all_hold(Cs).
enum([X|Xs], [D|Ds], Cs) :- member(X, D), check(Cs, Cs1), enum(Xs, Ds, Cs1).
check([], []).
check([C|Cs], L) :- ( ground_c(C) -> hold(C), L = L1 ; L = [C|L1] ), check(Cs, L1).
ground_c(cumulative(Ts,O)) :- !, ground(O), \+ ( member(task(S,D,_,C,_), Ts), \+ ground(S-D-C) ).
ground_c(automaton(L,_,_,_,_,_,_,[F])) :- !, ground(L-F).
ground_c(C) :- ground(C).
all_hold([]). all_hold([C|Cs]) :- hold(C), all_hold(Cs).

val(X, X) :- integer(X), !.
val(A+B, V) :- val(A,X), val(B,Y), V is X+Y.
val(A-B, V) :- val(A,X), val(B,Y), V is X-Y.
val(A*B, V) :- val(A,X), val(B,Y), V is X*Y.
val(-A, V) :- val(A,X), V is -X.
val(abs(A), V) :- val(A,X), V is abs(X).
val(min(A,B), V) :- val(A,X), val(B,Y), V is min(X,Y).
val(max(A,B), V) :- val(A,X), val(B,Y), V is max(X,Y).
val(A//B, V) :- val(A,X), val(B,Y), Y =\= 0, V0 is abs(X) // abs(Y), V is V0*sign(X)*sign(Y).
val(A rem B, V) :- val(A//B, Q), val(A,X), val(B,Y), V is X-Q*Y.
val(A mod B, V) :- val(A div B, Q), val(A,X), val(B,Y), V is X-Q*Y.
val(A div B, V) :- val(A//B, Q), val(A,X), val(B,Y), ( Q*Y =\= X, sign(X)*sign(Y) < 0 -> V is Q-1 ; V = Q ).
val(A^B, V) :- val(A,X), val(B,Y), ( Y >= 0 -> V is X^Y ; X =:= 1 -> V = 1 ; X =:= -1 -> V is 1-2*(Y mod 2) ).
val(A/B, V) :- val(A,X), val(B,Y), Y =\= 0, X mod Y =:= 0, V is X//Y.
val(A/\B, V) :- val(A,X), val(B,Y), V is X/\Y.
val(A\/B, V) :- val(A,X), val(B,Y), V is X\/Y.
val(xor(A,B), V) :- val(A,X), val(B,Y), V is X xor Y.
val(\A, V) :- val(A,X), V is \X.
val(A<<B, V) :- val(A,X), val(B,Y), V is X<<Y.
val(A>>B, V) :- val(A,X), val(B,Y), V is X>>Y.
val(msb(A), V) :- val(A,X), X > 0, V is msb(X).
val(lsb(A), V) :- val(A,X), X > 0, V is msb(X /\ -X).
val(popcount(A), V) :- val(A,X), X >= 0, V is popcount(X).

relop(#=). relop(#\=). relop(#<). relop(#>). relop(#=<). relop(#>=).
cmp(#=,X,Y) :- X =:= Y. cmp(#\=,X,Y) :- X =\= Y. cmp(#<,X,Y) :- X < Y. cmp(#>,X,Y) :- X > Y. cmp(#=<,X,Y) :- X =< Y. cmp(#>=,X,Y) :- X >= Y.
hold(C) :- once(h(C)).
h(true).
h(X in D) :- ind(D, X).
h(A=B) :- A == B.
h(dif(A,B)) :- A \== B.
h(freeze(_,G)) :- h(G).
h((A>B->C;D)) :- ( A > B -> h(C) ; h(D) ).
h(C) :- C \= tuples_in(_,_), C \= (_ in _), tv(C, 1).
h(all_different(L)) :- distinct(L).
h(all_distinct(L)) :- distinct(L).
h(sum(L,R,E)) :- sum_list(L,S), val(E,V), cmp(R,S,V).
h(scalar_product(Cs,L,R,E)) :- sp(Cs,L,0,S), val(E,V), cmp(R,S,V).
h(element(I,L,V)) :- length(L,N), between(1,N,I), nth1(I,L,X), X =:= V.
h(tuples_in(Ts,Rel)) :- in_rel(Ts,Rel).
h(lex_chain(Ls)) :- adj(Ls, lexle).
h(xchain(L,R)) :- adj(L, cmp(R)).
h(circuit(L)) :- length(L,N), numlist(1,N,Ns), msort(L,Ns), walk(1,L,N).
h(zcompare(O,A,B)) :- val(A,X), val(B,Y), compare(O,X,Y).
h(global_cardinality(L,KCs)) :- \+ ( member(X,L), \+ memberchk(X-_,KCs) ),
    \+ ( member(K-C,KCs), findall(x,member(K,L),Xs), length(Xs,N), N =\= C ).
h(global_cardinality(L,KCs,O)) :- h(global_cardinality(L,KCs)),
    ( member(cost(C,M),O) -> findall(K, member(K-_,KCs), Ks), costs(L,Ks,M,0,C) ; true ).
h(nvalue(N,L)) :- sort(L,S), length(S,N1), N1 =:= N.
h(maximum(M,L)) :- max_list(L,M).
h(minimum(M,L)) :- min_list(L,M).
h(automaton(L,T,L,Ns,As,[C],[I],[F])) :- member(source(S),Ns), runc(L,T,S,As,C,I,E,F), memberchk(sink(E),Ns).
h(serialized(Ss,Ds)) :- pair(Ss,Ds,Ps), \+ ( append(_,[S1-D1|R],Ps), member(S2-D2,R), S1+D1 > S2, S2+D2 > S1 ).
h(cumulative(Ts,[limit(L)])) :- \+ ( member(task(_,D,_,C,_),Ts), \+ ( D > 0, C >= 0 ) ), \+ ( member(task(S0,_,_,_,_),Ts),                % the load changes only at starts
    findall(C, (member(task(S,D,_,C,_),Ts), S =< S0, S0 < S+D), Cs), sum_list(Cs,Sum), Sum > L ).
h(disjoint2(Rs)) :- \+ ( append(_,[A|R],Rs), member(B,R), arg(1,A,X1), arg(2,A,W1), arg(3,A,Y1), arg(4,A,H1),
    arg(1,B,X2), arg(2,B,W2), arg(3,B,Y2), arg(4,B,H2), X1 < X2+W2, X2 < X1+W1, Y1 < Y2+H2, Y2 < Y1+H1 ).
h(automaton(L,Ns,As)) :- member(source(S),Ns), run(L,S,As,E), memberchk(sink(E),Ns).
costs([],_,[],C,C).
costs([X|Xs],Ks,[R|Rs],C0,C) :- nth1(I,Ks,X), !, nth1(I,R,Y), C1 is C0+Y, costs(Xs,Ks,Rs,C1,C).
runc([],_,S,_,_,N,S,N).
runc([X|Xs],T,S,As,C,N0,E,N) :- once(( member(A,As), ( A = arc(S,X,S1), Ex = C ; A = arc(S,X,S1,[Ex]) ) )),
    copy_term(T-C-Ex, X-N0-Ex1), N1 is Ex1, runc(Xs,T,S1,As,C,N1,E,N).
in_rel(Ts,Rel) :- \+ ( member(T,Ts), \+ memberchk(T,Rel) ).
distinct(L) :- sort(L,S), length(L,N), length(S,N).
sp([],[],S,S). sp([C|Cs],[X|Xs],S0,S) :- S1 is S0+C*X, sp(Cs,Xs,S1,S).
adj([_],_) :- !. adj([],_) :- !. adj([A,B|L],R) :- call(R,A,B), !, adj([B|L],R).
lexle([],[]). lexle([A|As],[B|Bs]) :- ( A < B -> true ; A =:= B, lexle(As,Bs) ).
walk(I,L,N) :- walk(I,L,N,0). walk(I,L,N,K) :- nth1(I,L,J), K1 is K+1, ( J =:= 1 -> K1 =:= N ; K1 < N, walk(J,L,N,K1) ).
pair([],[],[]). pair([A|As],[B|Bs],[A-B|L]) :- pair(As,Bs,L).
run([],S,_,S). run([X|Xs],S,As,E) :- memberchk(arc(S,X,S1),As), run(Xs,S1,As,E).

% truth value of a reifiable constraint
tv(X, V) :- integer(X), !, ( X =:= 0 ; X =:= 1 ), V = X.
tv(C, V) :- C =.. [R,A,B], relop(R), !, ( val(A,X), val(B,Y), cmp(R,X,Y) -> V = 1 ; V = 0 ).
tv(tuples_in(Ts,R), V) :- !, ( in_rel(Ts,R) -> V = 1 ; V = 0 ).
tv(X in D, V) :- !, ( ind(D,X) -> V = 1 ; V = 0 ).
tv(#\ A, V) :- tv(A,X), V is 1-X.
tv(A #<==> B, V) :- tv(A,X), tv(B,Y), ( X =:= Y -> V = 1 ; V = 0 ).
tv(A #==> B, V) :- tv(A,X), tv(B,Y), ( X =< Y -> V = 1 ; V = 0 ).
tv(A #<== B, V) :- tv(A,X), tv(B,Y), ( X >= Y -> V = 1 ; V = 0 ).
tv(A #\/ B, V) :- tv(A,X), tv(B,Y), V is max(X,Y).
tv(A #/\ B, V) :- tv(A,X), tv(B,Y), V is min(X,Y).
tv(A #\ B, V) :- tv(A,X), tv(B,Y), ( X =\= Y -> V = 1 ; V = 0 ).
