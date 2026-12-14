# Modal Mu-Calculus

The Modal Mu-Calculus extends Hennessy-Milner modal logic (`[a]phi` and `<a>phi`) with explicit least (`mu`) and greatest (`nu`) fixpoint binders over state sets. Strictly more expressive than LTL, CTL, and CTL*, it serves as the foundational assembly language of temporal model checking via Parameterized Boolean Equation Systems (PBES) in toolchains such as mCRL2.

## Implementation notes

- Each `code.mcf` writes pure mCRL2 modal mu-calculus fixpoint formulas over transition action `step` and state-predicate probe actions (`cs1`, `cs2`, `req`, `grant`, `try`, `enabled`, `cs`, `taken`), while `test.mcrl2` specifies the labeled transition system lowered via `mcrl22lps` and `lps2pbes` and solved by `pbes2bool`.
- `01-mutual-exclusion-safety` encodes invariant safety as a greatest fixpoint (`nu X`) and request-response as a greatest fixpoint wrapping a least fixpoint (`mu Y`) requiring finite-step arrival at `grant`.
- `02-fair-liveness-progress` encodes strong-fairness starvation-freedom directly as an alternation-depth-2 fixpoint formula dualizing both fair counterexample shapes (`G !cs && FG !enabled` and `G !cs && GF taken`).

## Trade-offs

- Explicit `mu` and `nu` fixpoints capture safety, liveness, fairness, and modulo-counting properties beyond CTL* within one minimal syntax.
- Alternation-depth-2 fixpoint formulas are substantially harder for humans to read and write without error than LTL or CTL, and parity-game or PBES solving grows with alternation depth.
