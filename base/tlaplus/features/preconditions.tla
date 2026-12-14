---- MODULE Preconditions ----
EXTENDS Integers, TLC

SafeDiv(a, b) ==
    IF Assert(b /= 0, "precondition b /= 0 failed")
    THEN a \div b
    ELSE 0

GuardedCall(a, b) ==
    IF b /= 0 THEN SafeDiv(a, b) ELSE 0
====
