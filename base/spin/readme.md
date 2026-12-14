# Spin

Spin is an explicit-state automata-based LTL model checker that translates Promela models and Linear Temporal Logic formulas into optimized C state-space verifiers (`pan`). It supports partial-order reduction, atomic `d_step` transitions, and acceptance-cycle checking (`spin -run -a -ltl`).

## Implementation notes

- `01-nat-commutativity` encodes a nondeterministic bounded unary-addition transition system in `code.pml` and verifies `ltl safety { [] (checked -> (sum_ab == sum_ba && sum_zero == cur_a)) }` in `test.pml`.
- `02-sorted-insert` models nondeterministic insertions into a bounded sorted array with `d_step` invariant checks in `code.pml` and checks `ltl safety { [] (sorted_ok && membership_ok) }` in `test.pml`.
- `03-state-machine-invariant` runs two Peterson mutual exclusion processes in `code.pml` and verifies `ltl safety { [] !(in_cs[0] && in_cs[1]) }` in `test.pml`.

## Trade-offs

- Compiling models to specialized C verifiers explores millions of protocol states rapidly and produces minimal counterexample trails.
- Explicit state exploration remains bounded by finite variable ranges and process counts to avoid state-space explosion.
