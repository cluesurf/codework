# miniKanren Logic

Unification backtracking constraint solving and nondeterminism.

## Backtracking

- Feature slug: `backtracking`
- Support: built in

Return to an earlier choice when a later goal fails.

## Logic variables

- Feature slug: `logic-variables`
- Support: built in

Represent unknown values to be determined through constraints.

## Unification

- Feature slug: `unification`
- Support: built in

Find compatible bindings that make terms equal.

## Constraint propagation

- Feature slug: `constraint-propagation`
- Support: library

Add implied constraints while keeping matched constraints.

## Constraint unification

- Feature slug: `constraint-unification`
- Support: library
- Reference: https://cuelang.org/docs/tour/basics/unification/

Combine repeated field constraints and reject incompatible values.

## Cut

- Feature slug: `cut`
- Support: unsupported

Commit to choices made since entering a predicate.
