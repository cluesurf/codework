# SMT-LIB

SMT-LIB 2 is the standardized input and interaction language for Satisfiability Modulo Theories solvers such as Z3, cvc5, Bitwuzla, and Yices. Scripts declare sorted constants and functions under a declared background logic (such as `QF_LIA` for quantifier-free linear integer arithmetic), assert logical formulas, and query satisfiability or models incrementally with `push` and `pop`.

## Implementation notes

- Each `code.smt2` declares the logic, decision variables, and pure domain constraints without solver commands, while `test.smt2` appends incremental `(push 1)`, `(check-sat)`, `(get-value ...)`, and `(pop 1)` checks.
- `01-n-queens` encodes the 8-queens problem over integer column variables `q0` through `q7` using three global `distinct` constraints for columns and both diagonals.
- `02-graph-coloring` models 3-coloring of a 6-vertex triangular prism graph and verifies both that a 3-coloring is satisfiable and that restricting colors to `{0, 1}` is unsatisfiable.
- `03-knapsack-01` encodes 0/1 item choices over linear integer constraints and certifies optimality in standard SMT-LIB 2.6 by checking satisfiability at value `63` and unsatisfiability strictly above `63`, avoiding solver-specific optimization extensions.

## Trade-offs

- Standardized S-expression syntax allows identical problem scripts to be benchmarked across independent SMT solvers without translation.
- Pure SMT-LIB 2.6 lacks a native file `include` directive and standard optimization commands, so multi-file harnesses concatenate model and query scripts and encode optimality via bound assertions.
