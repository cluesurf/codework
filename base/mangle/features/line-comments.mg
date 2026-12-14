# Computes double the supplied integer value.
Decl double_value(N, Out) bound [/number, /number].

double_value(N, Out) :-
  Out = fn:mult(N, 2). # multiply N by 2

sample_double(Out) :- double_value(21, Out).
