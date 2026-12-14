---- MODULE code ----
EXTENDS Integers, Sequences, FiniteSets

IsSorted(seq) ==
    \A i \in 1..(Len(seq) - 1) : seq[i] <= seq[i + 1]

CountOf(seq, value) ==
    Cardinality({i \in 1..Len(seq) : seq[i] = value})

RECURSIVE InsertSorted(_, _)
InsertSorted(seq, key) ==
    IF Len(seq) = 0 THEN <<key>>
    ELSE IF key <= Head(seq) THEN <<key>> \o seq
    ELSE <<Head(seq)>> \o InsertSorted(Tail(seq), key)

PreservesMembership(seq, key, result) ==
    /\ Len(result) = Len(seq) + 1
    /\ \A v \in (RangeSet(result) \cup {key}) :
         CountOf(result, v) = CountOf(seq, v) + (IF v = key THEN 1 ELSE 0)

RangeSet(seq) ==
    {seq[i] : i \in 1..Len(seq)}
====
