---- MODULE ExponentiationOperator ----
EXTENDS Integers

\* In TLA+, ^ is non-associative (parenthesize) and binds tighter than unary minus.
PowerChain == 2 ^ (3 ^ 2)
NegatedPower == -2 ^ 2

Check == PowerChain = 512 /\ NegatedPower = -4
====
