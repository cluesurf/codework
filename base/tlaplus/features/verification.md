# TLA+ Verification

Contracts dependent proofs totality and model checking.

## Strong fairness

- Feature slug: `strong-fairness`
- Support: built in

Require progress for actions enabled infinitely often.

## Stuttering steps

- Feature slug: `stuttering-steps`
- Support: built in

Allow transitions leaving selected state variables unchanged.

## Weak fairness

- Feature slug: `weak-fairness`
- Support: built in

Require eventual execution under continuous enablement.

## Bounded model finding

- Feature slug: `bounded-model-finding`
- Support: built in

Search finite scopes for witnesses or counterexamples.

## Tactic scripts

- Feature slug: `tactic-scripts`
- Support: built in

Construct proofs through operations on goals.

## Class invariants

- Feature slug: `class-invariants`
- Support: workaround

Require consistency at defined object boundaries.

## Preconditions

- Feature slug: `preconditions`
- Support: workaround

Specify obligations that callers must establish.
