# Z notation

Z notation (ISO/IEC 13568) is a state-based formal specification language built on typed Zermelo-Fraenkel set theory and predicate logic. Specifications are structured into reusable schemas separating state invariants from operation preconditions and postconditions, checked by tools such as Community Z Tools (CZT) and ProofPower.

## Implementation notes

- `01-nat-commutativity` declares recursive natural-number addition via an axiomatic definition in `code.zed` and states right identity and commutativity conjectures in `test.zed`.
- `02-sorted-insert` defines `IsSorted`, `CountOf`, and the `InsertSorted` operation schema over integer sequences in `code.zed`, paired with sortedness and multiset preservation theorems in `test.zed`.
- `03-state-machine-invariant` defines the `MutexState` schema and `InitMutex`, `Request`, `EnterCS`, and `ExitCS` transition schemas in `code.zed`, with invariant preservation conjectures in `test.zed`.

## Trade-offs

- Schema calculus keeps complex state invariants and operation interfaces modular and readable in specification documents.
- Standard Z lacks built-in execution or automated model checking without translating schemas into external provers or animators.
