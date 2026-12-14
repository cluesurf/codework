---- MODULE ConstantDeclarations ----
EXTENDS Integers

MAX_RETRIES == 3

TotalAttempts(extra) == MAX_RETRIES + extra

CheckAttempts == TotalAttempts(2) = 5
====
