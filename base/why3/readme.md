# Why3

Why3 is a deductive verification platform centered on a polymorphic first-order logic with algebraic datatypes, recursive functions, and inductive predicates. Verification conditions are generated and transformed inside Why3 before being dispatched to external automated solvers (Alt-Ergo, Z3, CVC5) or interactive provers (Rocq, Isabelle).

## Implementation notes

- Each benchmark places pure logical theories in `code.why` (`.why` logic layer, distinct from executable WhyML `.mlw` programs), while `test.why` imports `code.Code` and checks concrete verification `goal` obligations with `why3 prove`.
- Natural number commutativity defines `unary` and `add_unary` inside `theory Code` and states right identity, right successor distribution, and commutativity lemmas.
- Sorted insertion imports `int.Int`, `list.List`, and `list.Mem`, proving `is_sorted` preservation and exact `mem` equivalence for `insert_sorted`.
- The mutual exclusion protocol declares inductive `step` and `reachable` predicates over `protocol_state`, proving that every reachable state preserves `safety_invariant` and `mutual_exclusion`.

## Trade-offs

- Decoupling logical specifications from individual provers lets teams switch or combine multiple SMT and interactive backends without rewriting theories.
- Inductive goals over algebraic datatypes often require induction transformations or intermediate lemmas when discharged purely by SMT solvers.
