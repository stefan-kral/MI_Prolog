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
% opt: labeling with min(E)/max(E); the objective values in enumeration order
result(opt, All, Lab, Opt, G, R) :-
    Opt = [MM|_], arg(1, MM, E),
    findall(V, (G, labeling(Opt, Lab), V is E), Vs),
    R = objs(Vs), All = All.
% resid: the residual goals of copy_term/3, re-posted on the copy, must have
% the same solutions as the original (list: SWI/Scryer, conjunction: MI)
result(resid, All, Lab, Opt, G, R) :-
    findall(All, (G, labeling(Opt, Lab)), L0), sort(L0, L),
    findall(C, ( G, copy_term(All-Lab, C-CL, Gs), call_resid(Gs),
                 labeling(Opt, CL) ), K0), sort(K0, K),
    (   L == K -> R = same(L) ; R = resid_differs(L, K) ).
% fcopy: findall/3 copies the attributed variables with their constraints;
% labeling the copies must give the direct solutions
result(fcopy, All, Lab, Opt, G, R) :-
    findall(All, (G, labeling(Opt, Lab)), L0), sort(L0, L),
    findall(All-Lab, G, Cs),
    findall(C, ( member(C-CL, Cs), labeling(Opt, CL) ), K0), sort(K0, K),
    (   L == K -> R = same(L) ; R = fcopy_differs(L, K) ).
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

call_resid(Gs) :- ( is_list(Gs) -> call_list(Gs) ; call(Gs) ).
call_list([]).
call_list([G|Gs]) :- call(G), call_list(Gs).

% chain/2: SWI chain(Zs, Rel), clpz chain(Rel, Zs)
xchain(Zs, R) :-
    (   catch(chain([1,2], #<), _, fail) -> chain(Zs, R) ; chain(R, Zs) ).
