# Array literals allocate ordered sequences directly; fork collects length, first, and last.
Primes ← [2 3 5 7 11]
InspectPrimes ← |1.1 [⊃(⧻|⊢|⊣)]

Summary ← InspectPrimes Primes
⍤ "expected [5 2 11]" ≍ [5 2 11] Summary
&p Summary
