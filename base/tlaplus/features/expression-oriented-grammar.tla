---- MODULE ExpressionOriented ----
EXTENDS Integers

ParityLabel(n) ==
    LET label == IF n % 2 = 0 THEN "even" ELSE "odd"
    IN label
====
