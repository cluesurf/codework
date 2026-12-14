---- MODULE TacticScripts ----
EXTENDS Naturals, TLAPS

THEOREM AddZero == \A n \in Nat : n + 0 = n
PROOF
  <1>1. TAKE n \in Nat
  <1>2. n + 0 = n BY SMT
  <1>3. QED BY <1>2
====
