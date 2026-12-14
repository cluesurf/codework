# HOL Light

HOL Light is a minimalist LCF-style theorem prover for classical higher-order logic implemented in OCaml. Its trusted logical kernel defines only ten primitive inference rules and a small set of axioms over simply typed lambda terms, while proof scripts execute as OCaml programs using Camlp5 term quotations.

## Implementation notes

- Each benchmark places inductive definitions, recursive functions, and kernel-checked theorems in `code.ml`, while `test.ml` loads `code.ml` via `#use` and instantiates concrete verification checks.
- Natural number commutativity defines `unary` with `define_type` and proves right identity, right successor distribution, and commutativity using `MATCH_MP_TAC unary_INDUCT` and `ASM_REWRITE_TAC`.
- Sorted insertion uses `define`, `LIST_INDUCT_TAC`, `COND_CASES_TAC`, and `ARITH_TAC` to prove sortedness preservation and `MEM` equivalence.
- The mutual exclusion protocol encodes `phase`, `owner`, and `state` datatypes with `new_inductive_definition` for `step` and `reachable`, proving mutual exclusion across all reachable states by rule induction.

## Trade-offs

- The compact OCaml kernel keeps the trusted computing base easy to audit independently.
- Proofs are built through explicit OCaml tactic combinators with minimal built-in IDE interactivity or structured proof syntax.
