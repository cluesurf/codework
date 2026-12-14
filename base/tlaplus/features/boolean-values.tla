---- MODULE BooleanValues ----

IsReady == TRUE
HasError == FALSE

CanProceed == IsReady /\ ~HasError
Blocked == ~IsReady \/ HasError
\* Integers like 1 are distinct from BOOLEAN values TRUE and FALSE.
====
