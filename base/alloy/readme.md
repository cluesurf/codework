# Alloy

Alloy is a declarative relational modeling language grounded in first-order relational logic with transitive closure and linear temporal operators (Alloy 6). Models are compiled into Boolean satisfiability queries within finite scopes to find counterexamples automatically.

## Implementation notes

- `01-nat-commutativity` defines a finite Peano ordering over `Nat` and a partial relational addition table `Arith.add` in `code.als`, then checks `rightIdentity` and `commutativity` up to scope 8 in `test.als`.
- `02-sorted-insert` specifies `isSorted`, `countOf`, and relational `sortedInsert` over integer sequences in `code.als` and checks sortedness and element multiplicity assertions in `test.als`.
- `03-state-machine-invariant` uses Alloy 6 mutable relations (`var`) and `always` temporal constraints to model Peterson's two-process mutual exclusion protocol in `code.als`, verified across bounded traces in `test.als`.

## Trade-offs

- Bounded SAT-based checking produces concrete counterexample instances quickly without requiring interactive proofs.
- Scope bounds mean passing checks guarantee absence of counterexamples up to the declared universe size rather than for arbitrary infinite instances.
