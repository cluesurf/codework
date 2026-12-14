# MiniZinc

MiniZinc is a typed, solver-independent constraint modeling language. A model declares parameters, finite-domain decision variables, global constraints from `globals.mzn`, and a `solve` objective (`satisfy`, `minimize`, or `maximize`), then compiles to FlatZinc for execution on CP, MIP, SAT, or SMT backends such as Gecode, Chuffed, OR-Tools, and HiGHS.

## Implementation notes

- Each `code.mzn` declares a reusable parameterized constraint model, while `test.mzn` imports it via `include "code.mzn"`, binds concrete instance data, and formats solver output.
- `01-n-queens` uses three `alldifferent` global constraints over columns and both diagonals for `n = 8`.
- `02-graph-coloring` models 3-coloring on the 6-vertex, 9-edge triangular prism graph with pairwise inequality constraints and symmetry breaking (`color[1] = 1`).
- `03-knapsack-01` uses linear sums over binary decision variables (`0..1`) with `solve maximize total_value` to reach the optimal value `63` within capacity `15`.

## Trade-offs

- Separating high-level models from FlatZinc flattening enables fair backend comparison across constraint programming, integer linear programming, and SAT solvers from one source file.
- Modeling performance depends heavily on choosing global constraints and symmetry-breaking predicates that match the target solver's propagation strength.
