---- MODULE InfixApplication ----
EXTENDS Integers

a %% b == (b % a) = 0

Divides(a, b) == a %% b

CheckDivides == 3 %% 12
====
