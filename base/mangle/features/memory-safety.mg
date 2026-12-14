# Mangle values are immutable and managed safely with zero raw pointers or aliasing.
Decl numbers(Xs) bound [fn:List(/number)].
numbers([10, 20, 30]).

sum_numbers(Total) :-
  numbers(Xs),
  :list:member(X, Xs)
  |> do fn:group_by(), let Total = fn:sum(X).

with_extra(Ys) :-
  numbers(Xs),
  Ys = fn:list:append(Xs, 40).
