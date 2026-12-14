---- MODULE LexicalScope ----
EXTENDS Integers

Base == 10
AddBase(x) == x + Base

Caller ==
    LET Base == 100
    IN AddBase(5)
====
