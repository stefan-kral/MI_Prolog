# Erwartungen aus PrologEx

Übernommen aus [stefan-kral/prolog-ex](https://github.com/stefan-kral/prolog-ex)
(MIT), Stand `cbb3dc1` (2026-11-29):

- `runner.pl` – der portable Prüfer (`test/programs/runner.pl`),
- `programs/` – die Programm-Batterie (`test/programs/`: chat80, Logtalks
  DCG-Beispiele, OEIS-Folgen, Peano, n-Damen, simplex); Herkunft und
  Lizenz je Datei im Kopf,
- `portable/` – ein Teil der exportierten Testtabellen (`test/portable/`):
  ohne die, die nur PrologEx-eigene Bibliotheken prüfen (bytes, pcre,
  stats, lfsr, number_theory, time_limits, commalist, rational, clpb,
  dcg_bytes, clpz_queue).

Format (aus PrologEx, nicht von Hand ändern): `NAME.pl` ist der Vorspann,
`NAME.checks.pl` die Erwartungen `expect/3`, `expect_count/2`,
`expect_first/3`, `expect_error/2`, `expect_throw/2`.

## Lauf

    make test-px              # oder: sh testing/px/run.sh [NAME ...]
    sh testing/px/run.sh -u   # baseline.txt neu schreiben

`driver.pl` meldet je Datei die verletzten Erwartungen (Nummer in der
`.checks.pl`); `baseline.txt` hält die, die MI derzeit verfehlt. `run.sh`
meldet nur Abweichungen davon: NEU verfehlt (Exit 1) und BEHOBEN. Die
Läufe gehen im Temp-Verzeichnis (clpz schreibt beim Laden
`clpz_generated.pl` ins aktuelle Verzeichnis).
