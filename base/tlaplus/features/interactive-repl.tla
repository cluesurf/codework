---- MODULE InteractiveRepl ----
EXTENDS Integers

\* Interactive session with: java -cp tla2tools.jar tlc2.REPL
\* (1) > x == 21
\* (2) > x * 2
\* 42
x == 21
Doubled == x * 2
====
