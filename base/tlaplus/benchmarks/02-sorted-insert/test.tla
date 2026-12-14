---- MODULE test ----
EXTENDS code

SampleSequences ==
    { <<>>, <<2>>, <<1, 3, 5>>, <<1, 2, 2, 4>> }

SampleKeys ==
    { 0, 1, 2, 3, 5, 6 }

VARIABLES inputSeq, insertKey, outputSeq

Init ==
    /\ inputSeq \in SampleSequences
    /\ insertKey \in SampleKeys
    /\ outputSeq = InsertSorted(inputSeq, insertKey)

Next ==
    /\ inputSeq' \in SampleSequences
    /\ insertKey' \in SampleKeys
    /\ outputSeq' = InsertSorted(inputSeq', insertKey')

Spec ==
    Init /\ [][Next]_<<inputSeq, insertKey, outputSeq>>

SortedInsertInvariant ==
    /\ IsSorted(inputSeq)
    /\ IsSorted(outputSeq)
    /\ PreservesMembership(inputSeq, insertKey, outputSeq)

ASSUME
    \A s \in SampleSequences, k \in SampleKeys :
        /\ IsSorted(s)
        /\ IsSorted(InsertSorted(s, k))
        /\ PreservesMembership(s, k, InsertSorted(s, k))

THEOREM Spec => []SortedInsertInvariant
====
