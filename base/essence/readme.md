# Essence

Essence is a high-level combinatorial problem specification language designed around abstract mathematical types such as sets, multisets, relations, partitions, and total or bijective functions. Rather than manually encoding decision variables as integer matrices, authors write specifications directly over combinatorial objects and let Conjure refine them into Essence Prime for Savile Row and backend SAT or CP solvers.

## Implementation notes

- Each `code.essence` declares an abstract `language Essence 1.3` problem specification (`given`, `find`, `such that`, `maximising`), while `test.param` supplies concrete parameter bindings via `letting ... be ...` executed by `conjure solve`.
- `01-n-queens` models the board as a `function (total, bijective) int(1..boardSize) --> int(1..boardSize)` so row and column uniqueness hold by type, leaving only the diagonal constraint.
- `02-graph-coloring` represents undirected edges directly as `set of set (size 2) of int(1..vertexCount)` and finds a total coloring function for the 6-vertex triangular prism graph.
- `03-knapsack-01` finds a subset `chosen : set of int(1..itemCount)` directly and maximizes the summed values within capacity `15`.

## Trade-offs

- Abstract combinatorial types keep specifications close to textbook discrete mathematics and eliminate manual representation choices before refinement.
- Automated refinement through Conjure and Savile Row adds compilation overhead and can generate multiple candidate representations whose solver speed varies across backends.
