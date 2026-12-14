# CUE Logic

Unification backtracking constraint solving and nondeterminism.

## Constraint propagation

- Feature slug: `constraint-propagation`
- Support: built in

Add implied constraints while keeping matched constraints.

## Constraint unification

- Feature slug: `constraint-unification`
- Support: built in
- Reference: https://cuelang.org/docs/tour/basics/unification/

Combine repeated field constraints and reject incompatible values.

## Default disjunctions

- Feature slug: `default-disjunctions`
- Support: built in
- Reference: https://cuelang.org/docs/howto/specify-a-default-value-for-a-field/

Prefer a marked alternative until stronger constraints exclude it.

## Unification

- Feature slug: `unification`
- Support: built in

Find compatible bindings that make terms equal.
