# Untyped facts can coexist with bounded predicate declarations.
load_raw(/valid, 21).
load_raw(/invalid, "bad").

Decl double_count(N, Out) bound [/number, /number].

double_count(N, Out) :-
  load_raw(/valid, N),
  Out = fn:mult(N, 2).
