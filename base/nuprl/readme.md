# Nuprl

Nuprl is an interactive proof development environment built on extensional Martin-Lof constructive type theory with a sequent-calculus refinement editor and an untyped underlying computation system. Proofs construct extractable programs through top-down refinement tactics (`NatInd`, `ListInd`, `D`, `Auto`) over typed propositions, subset types, and quotient types.

## Implementation notes

- Each benchmark keeps constructive definitions (`*D`) and refinement theorems (`*T`) in `code.prl`, while `test.prl` imports `code` (`*I code`) and checks concrete theorem instances and computational equalities.
- Natural number commutativity defines `add_unary` over `ℕ` and proves `add_zero_left`, `add_zero_right`, `add_succ_right`, and `add_commutativity` via `NatInd` and `Auto`.
- Sorted insertion defines `is_sorted`, `insert_sorted`, and `member` over `ℤ List` and proves sortedness preservation and bidirectional membership equivalence using `ListInd` and decidable ordering splits.
- The mutual exclusion protocol defines `ProcessPhase`, `LockOwner`, `ProtocolState`, `step_action`, and `run_trace`, proving `invariant_implies_mutex`, `step_preserves_invariant`, and `reachable_mutual_exclusion` by `ListInd`.

## Trade-offs

- Extensional equality and subset types allow direct reasoning about computational equivalence and partial functions without transport boilerplate.
- Extensional type theory makes type checking undecidable in general, requiring interactive or tactic-driven proof refinement for well-formedness goals.
