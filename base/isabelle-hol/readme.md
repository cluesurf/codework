# Isabelle/HOL

Isabelle/HOL is an LCF-style interactive theorem prover for classical higher-order logic built on Poly/ML. Inductive definitions, recursive functions, and proof obligations pass through a small ML inference kernel while proof methods such as `simp`, `auto`, and `induction` discharge routine goals.

## Implementation notes

- Each benchmark places pure datatypes, recursive functions, inductive predicates, and proved lemmas in `Code.thy`, while `Test.thy` imports `Code` and verifies exported theorem statements and ground evaluations with `thm` and `value`.
- Natural number commutativity defines a custom `unary` datatype (`Zero`, `Succ`) and proves right identity, right successor distribution, and commutativity by structural induction.
- Sorted insertion defines recursive `sorted` and `insert` over `nat list`, proving sortedness preservation and `set (insert x xs) = {x} Un set xs` membership equivalence.
- The mutual exclusion protocol encodes process phases, lock ownership, an inductive single-step transition relation, and reflexive-transitive reachability via `rtranclp`, deriving mutual exclusion for every reachable state.

## Trade-offs

- Classical higher-order logic with simplifier rules and automated tactics checks textbook invariants with concise proof scripts.
- Simple type theory excludes full dependent types, so invariants are stated as separate predicates and theorems rather than indexed data types.
