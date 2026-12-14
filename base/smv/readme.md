# SMV

SMV (Symbolic Model Verifier) is the original CMU BDD-based model checking language for verifying finite-state transition systems against Computation Tree Logic (`SPEC`) properties. Modules support synchronous assignments as well as asynchronous `process` interleaving.

## Implementation notes

- `01-nat-commutativity` defines a bounded unary adder module `unary_add(a, b)` in `code.smv` and verifies right identity and commutativity across all initial pairs in `0..6` using `SPEC AG` in `test.smv`.
- `02-sorted-insert` defines combinational sorted insertion over a three-element array `x0..x2` in `code.smv` and checks ordering and value-count preservation over all sorted inputs in `test.smv`.
- `03-state-machine-invariant` uses classic CMU SMV asynchronous `process worker` modules for Peterson's mutual exclusion protocol in `code.smv` and verifies `SPEC AG !(p1.loc = cs & p2.loc = cs)` in `test.smv`.

## Trade-offs

- Implicit BDD state representation checks concurrent interleavings exhaustively without explicit state enumeration.
- Classic CMU SMV supports CTL `SPEC` formulas only, uses `0`/`1` Booleans, and is sensitive to BDD variable ordering.
