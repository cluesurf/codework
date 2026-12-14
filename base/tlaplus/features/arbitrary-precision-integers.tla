---- MODULE ArbitraryPrecisionIntegers ----
EXTENDS Integers

TwoPow100 == 2 ^ 100

RECURSIVE Factorial(_)
Factorial(n) ==
    IF n = 0 THEN 1 ELSE n * Factorial(n - 1)

Fact30 == Factorial(30)
====
