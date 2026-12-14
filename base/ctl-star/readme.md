# CTL*

CTL* (Full Computation Tree Logic) strictly subsumes both LTL and CTL by allowing arbitrary nesting and Boolean combinations of linear temporal operators (`G`, `F`, `X`, `U`) inside branching path quantifiers (`A` and `E`). Formulas such as strong-fairness implications and existential recurrence (`E [ G F cs ]`) can be stated directly in one specification without external fairness annotations.

## Implementation notes

- Each `code.ctlstar` stores pure CTL* state formulas using PRISM's `A [ ... ]` and `E [ ... ]` syntax, while `test.pm` provides the non-deterministic PRISM `mdp` transition model verified directly via `prism {source} {code}`.
- `01-mutual-exclusion-safety` combines universal linear safety and request-response (`A [ G !(cs1 & cs2) ]`, `A [ G (req => F grant) ]`) with branching reachability (`E [ F cs1 ]`, `E [ F cs2 ]`).
- `02-fair-liveness-progress` verifies strong-fairness starvation-freedom (`A [ (G F enabled => G F taken) => G (try => F cs) ]`) alongside `E [ G F cs ]` (a branching-linear formula expressible in CTL* but neither pure LTL nor pure CTL).

## Trade-offs

- Unifying linear-time fairness and branching-time reachability eliminates the expressiveness gaps of both LTL and CTL.
- Model checking CTL* requires translating inner path subformulas into automata (combining LTL automata construction with CTL state-labeling), increasing worst-case complexity over pure CTL.
