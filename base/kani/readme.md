# Kani

Kani is a bit-precise bounded model checker for Rust built over CBMC. It lowers Rust MIR directly into goto-programs and checks assertions, integer overflow, out-of-bounds indexing, and unsafe memory operations across all symbolic inputs up to declared loop unwind bounds.

## Implementation notes

- Each benchmark keeps standard executable Rust definitions with zero verification syntax in `code.rs`, while `test.rs` imports `mod code;` and declares `#[kani::proof]` harnesses using `kani::any()` and `kani::assume(...)`.
- Natural number commutativity verifies both machine-word wrapping addition across the full `u32` domain and bounded recursive addition without overflow.
- Sorted insertion checks `insert_sorted` over a symbolic fixed-capacity `SortedBuffer` (`[i32; 8]`) for sortedness preservation, length increment, and exact membership equivalence for an arbitrary query value `y`.
- The mutual exclusion protocol verifies both single-step inductive preservation from any symbolic safe state and multi-step safety over arbitrary symbolic action sequences starting from `initial_state()`.

## Trade-offs

- Verification requires no manual proof annotations or loop invariants inside implementation files, making it practical for existing safe and unsafe Rust code.
- Bounded model checking guarantees exhaustive coverage only up to the chosen array capacities and loop unwind limits, and state spaces grow rapidly on large bit-widths.
