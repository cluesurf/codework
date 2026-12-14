# SDL

SDL (Specification and Description Language, ITU-T Z.100) models real-time and telecommunications systems as extended finite-state machines exchanging asynchronous signals over typed channels. The textual phrase representation (SDL/PR, `.pr`) is checked and compiled to C or Ada by tools such as OpenGEODE.

## Implementation notes

- `01-nat-commutativity` defines an iterative unary `AddNat` procedure inside `process NatArith` in `code.pr`, verified across bounded pairs by `process NatArithHarness` in `test.pr`.
- `02-sorted-insert` implements `IsSorted`, `CountOf`, and `InsertSorted` over bounded integer arrays inside `process SortedStore` in `code.pr` and verifies boundary insertions in `test.pr`.
- `03-state-machine-invariant` models a two-process mutual exclusion arbiter (`MutexArbiter`) tracking `inCS1` and `inCS2` in `code.pr` and pairs it with a safety observer process in `test.pr`.

## Trade-offs

- Explicit state-transition syntax aligns closely with telecommunications and aerospace protocol diagrams.
- Pure textual SDL/PR is verbose for mathematical data manipulation compared with algebraic specification languages.
