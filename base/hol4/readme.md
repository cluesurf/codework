# HOL4

HOL4 is an LCF-style interactive theorem prover for classical higher-order logic implemented in Standard ML (Poly/ML or Moscow ML). Theorems belong to an abstract ML type `thm` whose only constructors are the primitive inference rules of the kernel, so arbitrary ML programs can implement custom tactics and decision procedures safely.

## Implementation notes

- Each benchmark keeps algebraic datatypes, recursive definitions, inductive relations, and kernel-proved theorems in `code.sml`, while `test.sml` loads `code.sml` via `use` and checks theorem specializations and ground evaluations with `EVAL`.
- Natural number commutativity defines `unary` with `Datatype`, defines `add_unary` with `Define`, and proves right identity, right successor distribution, and commutativity by `Induct_on` and `rw`.
- Sorted insertion uses `bossLib` and `listTheory` to prove both `is_sorted (insert_sorted x xs)` preservation and `MEM y (insert_sorted x xs) <=> (y = x \/ MEM y xs)` membership equivalence.
- The mutual exclusion protocol models process phases, lock ownership, and a six-rule `Hol_reln` step relation, proving invariant preservation across `RTC step` via `RTC_INDUCT`.

## Trade-offs

- Embedding the logic directly inside Standard ML gives direct programmable access to terms, theorems, and custom proof automation.
- Tactic proofs rely heavily on backtick-quoted HOL terms inside ML and lack a separate declarative proof language by default.
