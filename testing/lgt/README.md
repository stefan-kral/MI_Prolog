# Logtalks Konformitätstests

`tests/` ist eine unveränderte Kopie von `tests/prolog` aus
[LogtalkDotOrg/logtalk3](https://github.com/LogtalkDotOrg/logtalk3)
(Paulo Moura, Apache License 2.0, siehe `LICENSE.txt` und `NOTICE.txt`),
Stand `4cbb4fa4` (2026-12-30): rund 4400 Tests zu ISO-Prolog und zu
verbreiteten Prädikaten darüber hinaus.

`lgtunit.pl` führt sie ohne Logtalk aus. Teil 1 darin stammt aus
[stefan-kral/prolog-ex](https://github.com/stefan-kral/prolog-ex)
(`conformance/lgtunit.pl`, MIT). Ziele in `{...}` laufen in `user`, mit den
Bibliotheken `lists`, `terms`, `between`, `compat` und `answer_sequences`.

## Lauf

    make test-lgt                              # dauert einige Sekunden
    sh testing/lgt/run.sh -v predicates/open   # ein Teil, mit Gründen
    sh testing/lgt/run.sh -u                   # baseline.txt neu schreiben

`baseline.txt` hält die Tests, die MI derzeit verfehlt. `run.sh` meldet nur
Abweichungen davon: NEU verfehlt (Exit 1) und BEHOBEN.

Neuerer Stand: `tests/` durch das neue `tests/prolog` ersetzen, dann `-u`.

## Bewusst anders in MI

In Klammern, wer es wie MI hält.

- `format/2,3`: `~a` nimmt Zahlen, und ein Term, der keine Liste ist, steht
  für `[Term]` (SWI).
- `foo(bar)` als Ausdruck: MI wertet zuerst das Argument aus,
  `type_error(evaluable,bar/0)`; die Tests erwarten `foo/1` (SWI, Scryer).
- `length(a,_)` scheitert, statt `type_error(list,a)` (Scryer, Trealla,
  PrologEx).
- `round(-3.5)` ist -4: Hälften weg von 0 (SWI, Scryer).
- `read_term(_, [variables(a)])` und Ähnliches scheitert, statt
  `domain_error(read_option,_)` (SWI, Scryer, Trealla, PrologEx).
- `predicate_property(_, _)` zählt auf, und eine unbekannte Eigenschaft
  scheitert (SWI).
- `writeq` schreibt Steuerzeichen oktal: `'\2\'`, nicht `'\x2\'`.
- `0'\e`, `0'\s`, `0'\d` und `0''` sind Syntaxfehler, wie in ISO.
- `log(7^7^7)` wird berechnet, statt `float_overflow`.
- Keine Klauselreferenzen (`assertz/2`, `erase/1`).
