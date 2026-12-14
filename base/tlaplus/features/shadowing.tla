---- MODULE Shadowing ----
EXTENDS Integers

value == "42"

ShadowedResult ==
    LET parsed == [value \in {42} |-> value][42]
    IN [value \in {parsed} |-> value * 2][parsed]
====
