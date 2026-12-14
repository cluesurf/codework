# Verus

Verus is a deductive program verifier for low-level Rust code backed by Z3. It adds `spec`, `proof`, and `exec` function modes inside `verus!` blocks and relies on Rust's ownership and borrow checking to discharge aliasing obligations without separation-logic framing overhead.

## Implementation notes

- Each benchmark keeps pure specifications, `proof fn` lemmas, and verified `exec` functions in `code.rs`, while `test.rs` imports `mod code;` and checks proof invocations and executable postconditions under `verus`.
- Natural number commutativity defines an algebraic `Unary` enum and proves `lemma_add_zero_left`, `lemma_add_zero_right`, `lemma_add_succ_right`, and `lemma_add_commutativity` by structural recursion with explicit `decreases` clauses.
- Sorted insertion verifies an executable `Vec<i64>` `insert_sorted` routine against `Seq<i64>` specifications for sortedness (`is_sorted`) and exact element membership (`result@.contains(y) <==> y == x || xs@.contains(y)`).
- The mutual exclusion protocol verifies both single-step transitions (`step_action`) and arbitrary action traces (`run_trace`) against `safety_invariant` and `mutual_exclusion`.

## Trade-offs

- Rust ownership types keep heap framing simple while compiling verified `exec` code directly with `rustc` at zero ghost overhead.
- Verus covers a defined subset of Rust and requires explicit loop invariants and trigger annotations on quantified sequence properties.
