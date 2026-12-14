# Event-B

Event-B is a formal system modeling and refinement notation supported by the Rodin platform and the ProB model checker. Instead of sequential procedures, systems are described as guarded atomic events over mathematical state variables, with refinement machines introducing verification theorems and concrete detail.

## Implementation notes

- `01-nat-commutativity` models iterative unary addition over bounded natural inputs in `code.bum` and attaches commutativity and right-identity verification theorems in refinement machine `test.bum`.
- `02-sorted-insert` defines a bounded sorted sequence machine with a guarded `insert` event in `code.bum` and checks ordering, length, and multiset preservation theorems in `test.bum`.
- `03-state-machine-invariant` specifies Peterson's two-process mutual exclusion protocol using guarded `request`, `enter`, and `exit` events in `code.bum` and checks mutual exclusion theorems in `test.bum`.

## Trade-offs

- Guarded atomic events decompose distributed and reactive system behavior cleanly across abstraction levels.
- Extracting sequential imperative code from abstract Event-B refinements requires dedicated code-generation plugins and strict determinism guards.
