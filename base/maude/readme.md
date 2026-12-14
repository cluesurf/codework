# Maude

Maude is a high-performance equational and rewriting logic system supporting executable algebraic specifications, breadth-first reachability search, and built-in LTL model checking. Functional modules (`fmod`) specify deterministic equational reductions while system modules (`mod`) model concurrent state transitions with rewrite rules (`rl`).

## Implementation notes

- `01-nat-commutativity` defines unary Peano addition (`UNARY-NAT`) in `code.maude` and executes equational reduction checks for right identity and commutativity over bounded domains in `test.maude`.
- `02-sorted-insert` specifies `isSorted`, `countOf`, `insertSorted`, and `preservesMembership` over integer lists in `code.maude`, verified by equational reductions across boundary inputs in `test.maude`.
- `03-state-machine-invariant` encodes Peterson's two-process mutual exclusion protocol as rewrite rules (`mod PETERSON-MUTEX`) in `code.maude` and verifies unreachability of `bothInCS` via Maude's exhaustive `search` command in `test.maude`.

## Trade-offs

- Equational rewriting and concurrent rewrite rules unify algebraic prototyping with state-space search cleanly.
- Functional modules require confluent and terminating equations to guarantee unique canonical normal forms.
