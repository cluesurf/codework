# JML

JML (Java Modeling Language) embeds behavioral interface specifications directly inside special Java comments (`/*@ ... @*/` and `//@`). Preconditions, postconditions, class invariants, loop invariants, and `assignable` frame clauses are checked statically via SMT solvers or compiled to runtime assertions by OpenJML (`openjml --esc`).

## Implementation notes

- `01-nat-commutativity` annotates iterative unary addition `Code.addNat` with loop invariants and a `decreases` measure in `code.java`, then verifies right identity and commutativity statically via OpenJML assertions in `test.java`.
- `02-sorted-insert` specifies sortedness and exact split-index membership postconditions on `Code.insertSorted` in `code.java` and verifies boundary insertions in `test.java`.
- `03-state-machine-invariant` enforces Peterson's two-process mutual exclusion as a JML `public invariant` over `spec_public` state fields in `code.java` and checks interleaved transitions in `test.java`.

## Trade-offs

- Embedding specifications inside standard Java comments keeps annotated files compilable by ordinary `javac` toolchains.
- Heap aliasing and frame annotations (`assignable`) add specification overhead on mutable object graphs.
