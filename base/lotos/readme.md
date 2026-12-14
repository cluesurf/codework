# LOTOS

LOTOS (Language Of Temporal Ordering Specification, ISO/IEC 8807) combines ACT ONE algebraic abstract data types with a process algebra descended from CCS and CSP. Protocol models separate equational data definitions from multi-way gate synchronization and are compiled and checked by the CADP toolbox (`caesar.adt` and `caesar`).

## Implementation notes

- `01-nat-commutativity` defines the ACT ONE `UnaryNat` algebraic data type (`zero`, `succ`, `add`, `eq`) in `code.lotos` and checks right identity and commutativity across bounded values in `test.lotos`.
- `02-sorted-insert` specifies equational `SortedNatList` operations (`insert`, `isSorted`, `countOf`) in `code.lotos` and runs ordered-insertion membership verification in `test.lotos`.
- `03-state-machine-invariant` models two workers synchronized with a lock process over `enter1`, `exit1`, `enter2`, and `exit2` in `code.lotos` and composes a parallel safety observer in `test.lotos`.

## Trade-offs

- Separating algebraic data equations from gate-synchronized behavior clarifies message protocols cleanly.
- Tooling outside CADP is limited, and verbose ACT ONE equations make rich data structures heavier than in modern typed languages.
