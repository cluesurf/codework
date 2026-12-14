# TLA+

TLA+ (Temporal Logic of Actions) is an untyped mathematical specification language built on Zermelo-Fraenkel set theory and linear-time temporal logic. Systems are modeled as initial state predicates and next-state action relations, then checked with the TLC explicit-state model checker, the Apalache symbolic checker, or the TLAPS proof system.

## Implementation notes

- `01-nat-commutativity` defines recursive unary addition (`Add`) over `Nat` in `code.tla` and checks right identity and commutativity across bounded domains in `test.tla` via `ASSUME` and state invariants.
- `02-sorted-insert` specifies `IsSorted`, `CountOf`, and `InsertSorted` over finite integer sequences in `code.tla`, then verifies sortedness and multiset preservation across boundary inputs in `test.tla`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion protocol (`flag`, `turn`, `pc`) in `code.tla` and checks `TypeOK /\ MutualExclusion` as a temporal safety invariant in `test.tla`.

## Trade-offs

- Set-theoretic operators express distributed state machines and concurrency interleavings directly before writing implementation code.
- Untyped specifications rely on explicit `TypeOK` invariants, and explicit-state checking scales exponentially with unbounded state spaces.
