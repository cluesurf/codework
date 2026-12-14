---- MODULE PureFunctions ----
EXTENDS Integers

SquareSum(a, b) == a * a + b * b

\* TLA+ operators are mathematically pure with no I/O or mutation.
Check == SquareSum(3, 4) = 25
====
