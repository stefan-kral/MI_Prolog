% Treiber für die Erwartungen aus PrologEx (runner.pl): je verletzter
% Erwartung eine Zeile "FAIL <Nr> <Erwartung>" (Nr: Position in der
% .checks.pl-Datei, ab 1), am Ende "TOTAL <Anzahl>".
px_report :-
    findall(E, checks_expectation(E), Es),
    length(Es, N),
    px_each(Es, 1),
    write('TOTAL '), write(N), nl.

px_each([], _).
px_each([E|Es], I) :-
    ( catch(check_failure(E, _), _, true) ->
        write('FAIL '), write(I), write(' '),
        writeq(E), nl
    ; true ),
    I1 is I + 1,
    px_each(Es, I1).
