# Metamath

Metamath is a minimalist formal language and proof verification system grounded solely in symbolic substitution and disjoint-variable checks. A database declares constants (`$c`), variables (`$v`), floating and essential hypotheses (`$f`, `$e`), axioms (`$a`), and proved theorems (`$p ... $= ... $.`) whose proof strings encode reverse-Polish derivations checked by a compact verifier.

## Implementation notes

- Each benchmark keeps the self-contained formal axioms, grammar rules, and proved derived theorems in `code.mm`, while `test.mm` includes `$[ code.mm $]` and proves concrete theorem instances verified with `verify proof *`.
- Natural number commutativity axiomatizes unary `0`, `S`, `+`, and equality rules, then proves the inductive step theorems `add-zero-right-step`, `add-succ-right-step`, `add-comm-0`, and `add-comm-step` along with concrete checks in `test.mm`.
- Sorted insertion axiomatizes unary ordering, lists, `sorted`, `insert`, and `member`, then proves sortedness and membership derivation theorems verified step by step in reverse-Polish notation.
- The mutual exclusion protocol formalizes `phase`, `owner`, `state`, `safe`, `mutex`, `step`, and `reach`, proves `init-safe`, `init-mutex`, and `reach-implies-mutex`, and verifies a five-step protocol trace in `test.mm`.

## Trade-offs

- Reducing proof checking to token substitution allows independent verifiers to be implemented in a few hundred lines of code.
- Authoring raw reverse-Polish proof streams without an external proof assistant is low-level and verbose for large theories.
