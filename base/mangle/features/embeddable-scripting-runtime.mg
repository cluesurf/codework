# Embedded in a host Go program via github.com/google/mangle/engine.
# The host evaluates this ruleset and queries answer(N) to read 42.
Decl answer(N) bound [/number].

answer(N) :-
  N = fn:mult(6, 7).
