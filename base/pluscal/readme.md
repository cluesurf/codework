# PlusCal

PlusCal is an algorithmic pseudocode notation embedded inside TLA+ module comments and translated into TLA+ state machines by `pcal.trans`. It provides explicit atomic step labels, loops, procedures, and concurrent `process` blocks that compile directly to checkable TLC specifications.

## Implementation notes

- `01-nat-commutativity` writes an iterative unary addition algorithm inside `--algorithm NatCommutativity` in `code.tla` and verifies commutativity and right identity over bounded pairs in `test.tla`.
- `02-sorted-insert` implements imperative sequence insertion with `IsSorted` and `CountOf` helpers in `code.tla` and checks sortedness and multiset preservation across all steps in `test.tla`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion algorithm using `fair process proc \in {1, 2}` in `code.tla` and verifies `MutualExclusion` via TLC in `test.tla`.

## Trade-offs

- Imperative control flow lowers the barrier for specifying concurrent algorithms compared with writing raw TLA+ next-state disjunctions.
- Debugging subtle atomic granularity still requires inspecting the translated TLA+ labels and program counter states.
