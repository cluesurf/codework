# Circus

Circus is a unified formal specification and refinement language combining Z state schemas with CSP concurrent channels and processes under Unifying Theories of Programming. Specifications are typechecked with the Community Z Tools Circus dialect (`czt -d circus`) and refined toward concurrent implementations.

## Implementation notes

- `01-nat-commutativity` defines recursive natural addition and a reactive `NatAdder` process over typed channels in `code.circus`, paired with right-identity and commutativity theorems in `test.circus`.
- `02-sorted-insert` encapsulates a sorted sequence state schema inside a `SortedStore` Circus process with an `Insert` action in `code.circus` and states ordering and multiset preservation theorems in `test.circus`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion state and guarded CSP actions inside `MutexProtocol` in `code.circus`, verified by safety theorems in `test.circus`.

## Trade-offs

- Combining Z data invariants and CSP synchronization in one semantics supports unified refinement of stateful reactive systems.
- Tooling remains largely research-oriented compared with standalone CSP or TLA+ model checkers.
