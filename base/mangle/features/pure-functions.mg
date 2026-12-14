# Mangle rules and fn: expressions are strictly pure with zero side effects.
Decl square_sum(A, B, Out) bound [/number, /number, /number].

square_sum(A, B, Out) :-
  A2 = fn:mult(A, A),
  B2 = fn:mult(B, B),
  Out = fn:plus(A2, B2).

result(Out) :- square_sum(3, 4, Out).
