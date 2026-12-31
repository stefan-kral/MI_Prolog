% Treiber für die Erwartungen aus PrologEx (runner.pl): je verletzter
% Erwartung eine Zeile "FAIL <Erwartung>" (write_canonical: unabhängig von Operatoren),
% am Ende "TOTAL <Anzahl>".
px_report :-
    findall(E, checks_expectation(E), Es),
    length(Es, N),
    px_each(Es, 1),
    write('TOTAL '), write(N), nl.

px_each([], _).
px_each([E|Es], I) :-
    ( catch(check_failure(E, _), _, true), \+ px_last_digit(E) ->
        write('FAIL '), write_canonical(E), nl
    ; true ),
    I1 is I + 1,
    px_each(Es, I1).

% Werte der C-Mathematikbibliothek dürfen in der letzten Stelle abweichen:
% asin(0.5) ist unter Linux 0.5235987755982989, unter macOS ...88 (beide
% keine ganze Stelle neben dem wahren Wert).  Nur für diese Funktionen;
% Grundrechenarten, pi und e müssen genau stimmen.
px_last_digit(expect(X is F, [X], [[V]])) :-
    float(V),
    px_libm(F),
    catch(Y is F, _, fail),
    float(Y),
    abs(Y-V) =< 4.5e-16*abs(V).

px_libm(F) :-
    compound(F),
    F =.. [N|As],
    ( member(N, [sin,cos,tan,asin,acos,atan,atan2,sinh,cosh,tanh,asinh,acosh,atanh,exp,log,**,^]) -> true
    ; member(A, As), px_libm(A) -> true ).
