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

- `format/2,3`: `~a` nimmt Zahlen, und ein Term, der keine Liste ist, steht
  für `[Term]`.
- `foo(bar)` als Ausdruck: MI wertet zuerst das Argument aus,
  `type_error(evaluable,bar/0)`; die Tests erwarten `foo/1`.
