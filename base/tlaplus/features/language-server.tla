---- MODULE GreetLsp ----
EXTENDS Sequences

\* Analyzed by the TLA+ Language Server (tlaplus-lsp) for hover and definitions.
Greet(name) == "Hello, " \o name \o "!"

Greeting == Greet("Ada")
====
