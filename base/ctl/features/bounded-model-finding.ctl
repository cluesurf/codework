-- Bounded acyclicity up to depth 4 over a directed graph relation
AG (at_n0 -> !EX at_n0 && !EX (EX at_n0) && !EX (EX (EX at_n0)) && !EX (EX (EX (EX at_n0))))
-- Concrete cyclic counterexample witness within 4 transitions
EF (at_n0 && EX (at_n1 && EX (at_n2 && EX at_n0)))
