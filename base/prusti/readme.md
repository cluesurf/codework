# Prusti

Prusti is a static deductive verifier for Rust built on the Viper verification infrastructure. It translates Rust MIR and ownership permissions into Viper implicit dynamic frames automatically so engineers can specify functional `#[requires]`, `#[ensures]`, `#[pure]`, and `body_invariant!` contracts directly in Rust source.

## Implementation notes

- Each benchmark keeps `#[pure]` specifications and contract-verified functions in `code.rs`, while `test.rs` imports `mod code;` and verifies concrete calls and postconditions with `prusti-rustc`.
- Natural number commutativity defines recursive `#[pure]` addition over bounded non-negative integers (`add_nat`) and verifies right identity (`a + 0 == a`) and commutativity (`a + b == b + a`) without arithmetic overflow.
- Sorted insertion uses a fixed-capacity `SortedBuffer` (`[i32; 8]` plus `length`) with quantified `is_sorted` and `contains` pure predicates, proving sortedness preservation and element membership across `insert_sorted`.
- The mutual exclusion protocol verifies `safety_invariant` and `mutual_exclusion` across `initial_state`, `step_action`, and `run_trace` via loop `body_invariant!` checks.

## Trade-offs

- Automatic borrow-checker encoding eliminates manual separation logic framing for safe Rust references.
- Verification relies on Viper/Silicon SMT queries, which add compile latency and support a curated subset of Rust features and standard library containers.
