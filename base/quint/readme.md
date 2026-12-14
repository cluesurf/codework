# Quint

Quint is a statically typed executable specification language grounded in the Temporal Logic of Actions. It pairs functional syntax and static effect checking with built-in randomized simulation, unit test runs, and symbolic model checking through Apalache.

## Implementation notes

- `01-nat-commutativity` implements bounded unary addition via `foldl` over `0.to(a - 1)` in `code.qnt` (matching Quint's total non-recursive expression model) and checks identity and commutativity over `0..8` in `test.qnt`.
- `02-sorted-insert` defines `isSorted`, `countOf`, and `sortedInsert` over `List[int]` in `code.qnt` and verifies sortedness and multiset preservation across boundary fixtures in `test.qnt`.
- `03-state-machine-invariant` specifies Peterson's two-process mutual exclusion protocol with explicit `action` steps and `mutualExclusion` in `code.qnt`, checked via `test.qnt` runs and invariants.

## Trade-offs

- Static type and mode inference catch specification errors early before symbolic model checking runs.
- Bounded non-recursive folding keeps symbolic encoding tractable while requiring explicit finite bounds on iteration depth.
