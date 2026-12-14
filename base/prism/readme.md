# PRISM

PRISM is a probabilistic formal modeling language and model checker for discrete-time Markov chains, continuous-time Markov chains, and Markov decision processes. Models (`code.prism`) are paired with PCTL and quantitative temporal property files (`test.pctl`) checked via `prism`.

## Implementation notes

- `01-nat-commutativity` models an MDP computing iterative unary addition over bounded inputs `0..6` in `code.prism` and verifies universal and probability-1 identity and commutativity invariants in `test.pctl`.
- `02-sorted-insert` models insertion into a bounded sorted three-element tuple over `0..3` with `is_sorted` and `count_preserved` formulas in `code.prism` and checks them across all valid sorted inputs in `test.pctl`.
- `03-state-machine-invariant` encodes Peterson's two-process mutual exclusion protocol as a two-module MDP with shared `global turn` in `code.prism` and verifies zero violation probability (`Pmax=? [ F (s1=2 & s2=2) ]` and `A [ G !(s1=2 & s2=2) ]`) in `test.pctl`.

## Trade-offs

- Combining nondeterministic scheduling with exact probability bounds analyzes both hard safety invariants and randomized protocols.
- Explicit matrix and MTBDD representations require compact finite variable ranges to avoid numerical state-space blowup.
