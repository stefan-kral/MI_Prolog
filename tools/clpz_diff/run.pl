% Driver, loaded after the clpz/clpfd library and cases.pl.
% Prints one line per case: Id: Result.
% Domains in prop mode are printed with fd_dom/2; labeling results sorted.

run_all :- ( case(Id, All, Lab, Opt, G, Mode), run_one(Id, All, Lab, Opt, G, Mode), fail ; true ).

run_one(Id, All, Lab, Opt, G, Mode) :-
    catch(result(Mode, All, Lab, Opt, G, R), E, err_result(E, R)),
    copy_term(R, R1, _), term_variables(R1, Vs), name_vars(Vs, 0),
    write(Id), write(': '), writeq(R1), nl, flush_output.

result(label, All, Lab, Opt, G, R) :-
    findall(All, (G, labeling(Opt, Lab)), L0),
    sort(L0, L),
    length(L0, N0), length(L, N),
    ( N0 =:= N -> R = sols(L) ; R = sols_dup(L, N0) ).
result(prop, All, _, _, G, R) :-
    (   G -> doms(All, Ds), R = doms(Ds)
    ;   R = fail
    ).

doms([], []).
doms([V|Vs], [D|Ds]) :- ( integer(V) -> D = V ; fd_dom(V, D) ), doms(Vs, Ds).

err_result(error(F, _), error(F1)) :- !, norm_err(F, F1).
err_result(E, ball(E)).


norm_err(F, F).

name_vars([], _).
name_vars(['$VAR'(N)|Vs], N) :- N1 is N + 1, name_vars(Vs, N1).
