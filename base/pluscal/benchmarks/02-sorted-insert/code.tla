---- MODULE code ----
EXTENDS Integers, Sequences, FiniteSets, TLC

IsSorted(seq) ==
    \A i \in 1..(Len(seq) - 1) : seq[i] <= seq[i + 1]

CountOf(seq, value) ==
    Cardinality({i \in 1..Len(seq) : seq[i] = value})

RangeSet(seq) ==
    {seq[i] : i \in 1..Len(seq)}

(* --algorithm SortedInsert
variables
    input \in { <<>>, <<2>>, <<1, 3, 5>>, <<1, 2, 2, 4>> },
    key \in { 0, 1, 2, 3, 5, 6 },
    idx = 1,
    output = <<>>,
    done = FALSE;

begin
    Scan:
        while idx <= Len(input) /\ input[idx] < key do
            idx := idx + 1;
        end while;
    Splice:
        output := SubSeq(input, 1, idx - 1) \o <<key>> \o SubSeq(input, idx, Len(input));
        done := TRUE;
    Verify:
        assert IsSorted(output);
        assert Len(output) = Len(input) + 1;
        assert \A v \in (RangeSet(output) \cup {key}) :
            CountOf(output, v) = CountOf(input, v) + (IF v = key THEN 1 ELSE 0);
end algorithm; *)

SortedInsertInvariant ==
    done =>
        /\ IsSorted(output)
        /\ Len(output) = Len(input) + 1
        /\ \A v \in (RangeSet(output) \cup {key}) :
             CountOf(output, v) = CountOf(input, v) + (IF v = key THEN 1 ELSE 0)
====
