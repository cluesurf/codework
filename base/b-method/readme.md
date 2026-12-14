# B-Method

Classical B is a state-based formal specification and refinement language built on generalized substitution calculus and set theory. Specifications are written as Abstract Machines (`.mch`) with explicit invariants and operations, verified through proof obligations in Atelier B or automated state-space checking in ProB (`probcli`).

## Implementation notes

- `01-nat-commutativity` defines a bounded recursive addition function `add` over `0..6` in `code.mch` and verifies right identity and commutativity via `ASSERTIONS` in `test.mch`.
- `02-sorted-insert` models a bounded sorted sequence machine with an `insert` operation preserving sortedness in `code.mch` and checks multiset membership and ordering assertions in `test.mch`.
- `03-state-machine-invariant` specifies Peterson's two-process mutual exclusion protocol (`flag1`, `flag2`, `turn`, `loc1`, `loc2`) in `code.mch` and verifies `not(loc1 = cs & loc2 = cs)` under ProB model checking in `test.mch`.

## Trade-offs

- Stepwise refinement links abstract set-theoretic invariants directly to generated C or Ada implementations used in railway signaling.
- Deep refinement chains generate substantial interactive proof obligations when automated provers cannot discharge arithmetic or aliasing lemmas.
