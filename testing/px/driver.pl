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
    ( catch(check_failure(E, _), _, true) ->
        write('FAIL '), write_canonical(E), nl
    ; true ),
    I1 is I + 1,
    px_each(Es, I1).
