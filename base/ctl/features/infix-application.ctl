-- Infix propositional, relational, and binary until connectives
AG (divides_3_12 <-> (12 % 3 = 0))
A [ready U (12 % 3 = 0 && done)]
E [active U (divides_3_12 && !error)]
