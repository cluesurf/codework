---- MODULE HigherOrderFunctions ----
EXTENDS Integers

ApplyTwice(Fn(_), value) == Fn(Fn(value))

AddThree(x) == x + 3

Result == ApplyTwice(AddThree, 4)
====
