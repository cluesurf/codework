# TPTP

TPTP (Thousands of Problems for Theorem Provers) is the standard interchange language for automated theorem provers including Vampire, E, SPASS, and Zipperposition. It provides layered logical dialects covering untyped first-order form (`fof`), clause normal form (`cnf`), typed first-order form with arithmetic (`tff`), and typed higher-order form (`thf`).

## Implementation notes

- Each `code.p` defines typed predicates and domain axioms, while `test.p` imports them via native `include('code.p').` and states the verification `conjecture` proved by Vampire.
- `01-n-queens` uses `tff` with `$int` arithmetic (`$lesseq`, `$sum`) to express non-attacking column and diagonal constraints without negative offsets (`Q_i + i != Q_j + j` and `Q_i + j != Q_j + i`).
- `02-graph-coloring` uses pure untyped first-order form (`fof`) over a three-element color domain and nine adjacency disequalities for the triangular prism graph.
- `03-knapsack-01` uses `tff` linear integer arithmetic to define feasibility within capacity `15` and proves both achievability of value `63` and optimality (`$lesseq(V, 63)` for every feasible selection).

## Trade-offs

- First-order resolution and superposition provers produce independently checkable refutation proofs (SZS `Theorem` status) rather than unverified search outputs.
- Combinatorial finite-domain optimization scales slower in general first-order provers than in dedicated CP or SAT/SMT solvers, so encoding integer arithmetic concisely matters.
