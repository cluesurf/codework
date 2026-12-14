# WhyML

WhyML is the ML-family programming and specification language inside the Why3 verification platform. Programs combine algebraic types, mutable records, loop invariants, ghost lemma functions, and type invariants with region-based alias checking and extraction to OCaml and C.

## Implementation notes

- Each benchmark keeps verified executable programs, contracts, and ghost `let rec lemma` functions in `code.mlw`, while `test.mlw` imports `code.Code` and verifies concrete driver procedures with `why3 prove`.
- Natural number commutativity defines `let rec function add_unary` with a structural `variant` and proves right identity, right successor distribution, and commutativity as ghost lemma functions.
- Sorted insertion attaches `requires { is_sorted xs }`, `ensures { is_sorted result }`, and membership equivalence directly to the executable `insert_sorted` function.
- The mutual exclusion protocol uses a mutable `protocol_state` record equipped with a built-in WhyML `invariant { ... } by { ... }` clause so every state transition automatically verifies invariant preservation and mutual exclusion.

## Trade-offs

- Type invariants and region-based alias tracking keep imperative verification conditions concise without explicit separation logic annotations.
- Strict alias discipline restricts sharing mutable references across data structures compared to general-purpose ML code.
