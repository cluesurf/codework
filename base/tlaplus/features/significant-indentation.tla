---- MODULE SignificantIndentation ----
EXTENDS Integers

ClassifySign(n) ==
    CHOOSE label \in {"positive", "zero", "negative"} :
        \/ /\ n > 0
           /\ label = "positive"
        \/ /\ n = 0
           /\ label = "zero"
        \/ /\ n < 0
           /\ label = "negative"
====
