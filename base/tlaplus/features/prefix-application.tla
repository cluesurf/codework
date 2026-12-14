---- MODULE PrefixApplication ----
EXTENDS Integers

Add(a, b) == a + b
Mul(a, b) == a * b

ComputeScaled(a, b, c) == Mul(Add(a, b), c)

Result == ComputeScaled(3, 4, 5)
====
