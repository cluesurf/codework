# VDM++

VDM++ extends VDM-SL with classes, object references, inheritance, and permission-predicate concurrency guards. Class invariants and operation contracts are verified through proof obligation generation and executable checking in VDMJ and Overture.

## Implementation notes

- `01-nat-commutativity` implements static unary addition ``Code`Add`` with termination measures in `code.vdmpp` and verifies identity and commutativity over bounded domains inside `Test.Run()` in `test.vdmpp`.
- `02-sorted-insert` declares `SortedSeq`, `CountOf`, and `InsertSorted` with postconditions inside `class Code` in `code.vdmpp` and runs boundary verification cases in `test.vdmpp`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion protocol as a stateful class with an explicit class invariant and synchronization permissions in `code.vdmpp`, exercised via `test.vdmpp`.

## Trade-offs

- Class-level invariants and permission predicates unify structural modeling with concurrency contracts in one notation.
- Object references and inheritance introduce framing and aliasing complexity beyond flat VDM-SL modules.
