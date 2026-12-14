# Grammar, Constraint Solver, and Temporal Logic Domain Pack

## Constraint and SMT Solvers (`smt-lib`, `tptp`, `minizinc`, `essence`)
- `01-n-queens`: Place `N` queens on an `N x N` board with no shared row, column, or diagonal.
- `02-graph-coloring`: 3-color a fixed graph with adjacency constraints.
- `03-knapsack-01`: Maximize total value subject to integer capacity constraint.

## Parser Generators and Grammar Notations (`bnf`, `ebnf`, `abnf`, `peg`, `antlr`, `tree-sitter`, `lex`, `flex`, `yacc`, `bison`, `ragel`, `menhir`, `happy`, `lalrpop`)
- `01-sexp-grammar`: Formal grammar/lexer for the Codework Benchmark 06 S-expression language (`let`, `call`, `neg`, binary arithmetic, numbers, identifiers).
- `02-json-grammar`: Formal RFC 8259 JSON grammar/lexer (objects, arrays, strings with escapes, numbers, booleans, null).

## Temporal Logics (`ltl`, `ctl`, `ctl-star`, `mu-calculus`)
- `01-mutual-exclusion-safety`: Express invariant safety (`G !(cs1 && cs2)`) and request-response (`G (req -> F grant)`).
- `02-fair-liveness-progress`: Express starvation-freedom under strong fairness (`(GF enabled -> GF taken) -> G (try -> F cs)`).
