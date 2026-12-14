# VDM-SL

VDM-SL (ISO/IEC 13817-1) is the modular specification language of the Vienna Development Method. It combines abstract mathematical types (sets, sequences, maps, and invariant-constrained subtypes) with explicit functions, pre/post contracts, and stateful modules checked by VDMJ and Overture.

## Implementation notes

- `01-nat-commutativity` defines recursive unary addition `Add` with termination measure `measure a` in `code.vdmsl` and checks bounded universal identity and commutativity quantifiers in `test.vdmsl`.
- `02-sorted-insert` declares the invariant type `SortedSeq`, `CountOf`, and `InsertSorted` with explicit postconditions in `code.vdmsl`, then executes boundary insertion checks in `test.vdmsl`.
- `03-state-machine-invariant` defines a stateful Peterson mutual exclusion module (`state Mutex` with invariant `not (l1 = <CS> and l2 = <CS>)`) in `code.vdmsl` and exercises interleaved operations in `test.vdmsl`.

## Trade-offs

- Executable subsets allow direct animation and runtime contract checking alongside proof obligation generation.
- Base VDM-SL modules focus on sequential state and require VDM++ or VDM-RT extensions for explicit concurrent threads and timing.
