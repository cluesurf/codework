---- MODULE ArrayLiterals ----
EXTENDS Sequences

Primes == <<2, 3, 5, 7, 11>>

Summary == <<Len(Primes), Primes[1], Primes[Len(Primes)]>>
====
