---- MODULE ZeroAmbientIOPurity ----
EXTENDS Sequences

RECURSIVE TrimLeft(_), TrimRight(_)
TrimLeft(s) ==
    IF Len(s) > 0 /\ SubSeq(s, 1, 1) = " "
    THEN TrimLeft(SubSeq(s, 2, Len(s))) ELSE s
TrimRight(s) ==
    IF Len(s) > 0 /\ SubSeq(s, Len(s), Len(s)) = " "
    THEN TrimRight(SubSeq(s, 1, Len(s) - 1)) ELSE s

\* No clock, filesystem, or environment primitives exist in TLA+.
NormalizeName(s) == TrimRight(TrimLeft(s))
====
