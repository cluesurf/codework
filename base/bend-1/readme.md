# Bend 1

Bend 1 is the archived untyped parallel functional language targeting HVM2 interaction combinator nets. Pure recursive functions expressed with `bend` and `fold` compile automatically into lock-free parallel reduction graphs across parallel CPU threads and GPUs.

## Implementation notes

- Because Bend 1 is untyped and lacks static proof terms, each benchmark expresses algebraic definitions and executable property checkers in `code.bend` and runs bounded exhaustive verification harnesses in `test.bend` via `bend run-rs`.
- `runCommand` concatenates `code.bend` and `test.bend` inside `{buildDirectory}` because Bend 1 v0.2 executes single-file programs without a local module loader.
- Natural number commutativity defines unary Peano values (`Unary/Zero`, `Unary/Succ`) with `fold`-based addition and exhaustively checks identity and commutativity over all pairs up to `16`.
- Sorted insertion checks `is_sorted`, `insert_sorted`, and `member` equivalence across representative sorted lists and insertion boundaries.
- The mutual exclusion protocol exhaustively checks all 27 state combinations across all 6 transitions (`162` transitions) and a multi-step trace using `bend` loops.

## Trade-offs

- Automatic parallelization through `bend`/`fold` evaluates finite state spaces concurrently without explicit synchronization primitives.
- Without a static type system or theorem-proving kernel, guarantees are restricted to bounded executable checks rather than universal proofs.
