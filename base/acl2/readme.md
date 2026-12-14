# ACL2

ACL2 (A Computational Logic for Applicative Common Lisp) is a theorem prover and applicative subset of Common Lisp grounded in quantifier-free first-order logic with induction. Every function definition must pass a termination check using ordinal measures, after which ACL2's rewriting and induction waterfall discharges `defthm` conjectures automatically.

## Implementation notes

- Each benchmark keeps pure applicative function definitions and proved `defthm` rules in `code.lisp`, while `test.lisp` loads `code.lisp` via `ld` and checks concrete theorems and ground evaluations with `assert-event`.
- Natural number commutativity represents unary naturals structurally with `'zero` and `(cons 'succ ...)` so `add-unary` terminates by structural `acl2-count` and proves right identity, right successor distribution, and commutativity by induction.
- Sorted insertion proves both `sorted-p` preservation and `member-p` equivalence across arbitrary natural-number lists using `insert-sorted`.
- The mutual exclusion protocol encodes actions over a three-field state record and proves invariant preservation over single transitions (`step-preserves-invariant`) and arbitrary finite action traces (`reachable-mutual-exclusion`).

## Trade-offs

- Automated induction and simplification heuristics prove recursive list and state-machine invariants with minimal tactic scripting.
- Restriction to quantifier-free first-order logic requires expressing universal properties as open formulas and modeling higher-order abstractions via explicit action lists or interpreters.
