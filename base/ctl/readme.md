# CTL

Computation Tree Logic is a branching-time temporal logic where every temporal operator (`G`, `F`, `X`, `U`) is immediately paired with a path quantifier (`A` for all paths or `E` for some path). Pairing path quantifiers with temporal operators makes symbolic BDD model checking linear in both transition-system size and formula length.

## Implementation notes

- Each `code.ctl` holds pure CTL formulas without tool-specific directives, while `test.smv` defines the NuSMV Kripke transition system combined with `CTLSPEC` declarations at build time.
- `01-mutual-exclusion-safety` checks invariant safety (`AG !(cs1 & cs2)`), universal request-response (`AG (req -> AF grant)`), and existential reachability (`EF cs1`, `EF cs2`) to confirm critical sections are non-vacuously reachable.
- `02-fair-liveness-progress` checks starvation-freedom (`AG (try -> AF cs)`) under a model-level `COMPASSION (enabled, taken)` strong-fairness constraint declared in `test.smv`, because pure CTL without fairness annotations cannot express `(GF enabled -> GF taken)` as a state formula.

## Trade-offs

- Linear-time symbolic model checking in formula size and native existential path quantifiers (`EF`, `EG`, `EX`) handle reachability and branching specifications cleanly.
- Expressing strong fairness or combined `F G` / `G F` path conditions requires fair-CTL model constraints (`COMPASSION`, `JUSTICE`) rather than pure CTL formulas alone.
