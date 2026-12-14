---- MODULE RecursiveBindings ----
EXTENDS Integers

RECURSIVE Factorial(_)
Factorial(n) ==
    IF n = 0 THEN 1 ELSE n * Factorial(n - 1)

Result == Factorial(5)
====
