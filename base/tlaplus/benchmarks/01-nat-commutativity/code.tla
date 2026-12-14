---- MODULE code ----
EXTENDS Naturals

RECURSIVE Add(_, _)
Add(a, b) ==
    IF a = 0 THEN b
    ELSE 1 + Add(a - 1, b)

RightIdentity(a) ==
    Add(a, 0) = a

Commutative(a, b) ==
    Add(a, b) = Add(b, a)
====
