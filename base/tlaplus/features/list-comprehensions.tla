---- MODULE ListComprehensions ----
EXTENDS Integers, Sequences

Evens == SelectSeq(<<1, 2, 3, 4, 5, 6, 7, 8, 9, 10>>, LAMBDA n : n % 2 = 0)
EvenSquares == [i \in 1..Len(Evens) |-> Evens[i] * Evens[i]]

EvenSquareSet == {n * n : n \in {x \in 1..10 : x % 2 = 0}}
====
