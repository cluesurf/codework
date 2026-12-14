# ACSL

ACSL (ANSI/ISO C Specification Language) embeds first-order logic contracts, axiomatic definitions, pointer validity predicates, and loop invariants inside C comments (`/*@ ... */`). Annotated C headers (`code.h`) and verification drivers (`test.c`) are discharged deductively using Frama-C WP (`frama-c -wp -wp-rte`) over Alt-Ergo, Z3, and CVC5.

## Implementation notes

- `01-nat-commutativity` defines an ACSL `axiomatic UnaryNat` specification alongside a verified iterative C `add_nat` function in `code.h`, checked with identity and commutativity lemmas and assertions in `test.c`.
- `02-sorted-insert` defines the ACSL `Sorted` predicate and a memory-safe `insert_sorted` function with `\valid_read`, `\valid`, and `\separated` clauses in `code.h`, verified across boundary inputs in `test.c`.
- `03-state-machine-invariant` specifies `MutexSafe` and verified Peterson mutual exclusion state transitions in `code.h`, checked over interleaved steps in `test.c`.

## Trade-offs

- Direct verification of ISO C code checks memory safety, absence of signed integer overflow (`-wp-rte`), and functional contracts together.
- Explicit pointer validity, separation, and `assigns` clauses require careful annotation on heap-manipulating C code.
