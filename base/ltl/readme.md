# LTL

Linear Temporal Logic specifies properties over infinite linear execution traces using temporal modalities globally (`G`), eventually (`F`), next (`X`), and until (`U`) alongside propositional connectives. Because every formula constrains all paths from the initial state, LTL expresses both safety invariants and fairness-guarded liveness properties directly inside the logic.

## Implementation notes

- Each `code.ltl` holds pure LTL formulas without tool-specific directives, while `test.smv` defines a finite Kripke transition system in NuSMV that the build step combines with `LTLSPEC` wrappers for verification by `NuSMV`.
- `01-mutual-exclusion-safety` verifies mutual exclusion (`G !(cs1 & cs2)`) and request-response progress (`G (req -> F grant)`) against a deadlock-free two-process arbiter.
- `02-fair-liveness-progress` expresses strong fairness directly in LTL (`(G F enabled -> G F taken) -> G (try -> F cs)`), excluding the unfair starvation loop where `enabled` holds forever while `taken` never fires.

## Trade-offs

- LTL expresses streett and strong-fairness assumptions directly as logical implications without external model annotations.
- LTL cannot express branching existential properties such as reachability (`EF cs1`) or resetability (`AG EF init`), and automata-based model checking is worst-case exponential in formula length.
