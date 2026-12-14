# OCL

OCL (Object Constraint Language, OMG OCL 2.4) is a declarative, side-effect-free constraint and query notation attached to UML and MOF class models. Complete OCL documents (`.ocl`) express class invariants, derived operations, and pre/post contracts using collection quantifiers (`forAll`, `exists`, `asBag`) and `@pre` state references.

## Implementation notes

- `01-nat-commutativity` defines recursive unary addition `addNat`, `rightIdentity`, and `commutative` on `NatArith` in `code.ocl` and enforces bounded universal quantification invariants in `test.ocl`.
- `02-sorted-insert` specifies `isSorted`, `countOf`, `insertSorted`, and `SortedList::insert` pre/post contracts using `asBag()->including(key)` in `code.ocl`, paired with boundary invariants in `test.ocl`.
- `03-state-machine-invariant` defines class invariants and `@pre`-referenced `request`, `enter`, and `exit` operation contracts for Peterson's two-process mutual exclusion on `MutexProtocol` in `code.ocl`, verified by exclusion invariants in `test.ocl`.

## Trade-offs

- Rich collection operations and `@pre` expressions map directly onto UML domain models and Eclipse EMF validators.
- OCL itself does not execute general-purpose programs or discharge unbounded inductive proofs without external SMT or theorem-prover bridges.
