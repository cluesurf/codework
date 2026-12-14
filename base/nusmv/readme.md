# NuSMV

NuSMV is a symbolic model checker supporting ordered binary decision diagrams (BDD) and SAT-based bounded model checking over modular finite-state transition systems. It verifies invariant (`INVARSPEC`), Computation Tree Logic (`CTLSPEC`), and Linear Temporal Logic (`LTLSPEC`) specifications.

## Implementation notes

- `01-nat-commutativity` defines a finite-state iterative unary adder `MODULE NatAdd(a, b)` in `code.smv` and verifies right identity and commutativity across all initial pairs in `0..6` via `INVARSPEC` and `LTLSPEC` in `test.smv`.
- `02-sorted-insert` encodes insertion into a sorted three-element array over `0..4` with `is_sorted` and exact value count definitions in `code.smv` and checks them symbolically for every valid sorted input in `test.smv`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion protocol (`MODULE PetersonMutex`) in `code.smv` and checks mutual exclusion via `INVARSPEC`, `CTLSPEC`, and `LTLSPEC` in `test.smv`.

## Trade-offs

- Symbolic BDD and SAT engines verify large concurrent state spaces exhaustively without enumerating individual traces.
- All state variables require finite integer ranges or enumerations, and BDD performance depends on variable ordering.
