# miniKanren Logic

Unification backtracking constraint solving and nondeterminism.

## Goal directed evaluation

- Feature slug: `goal-directed-evaluation`
- Support: built in

Request further results of an expression when surrounding evaluation fails.

## Backtracking

- Feature slug: `backtracking`
- Support: built in

Return to an earlier choice when a later goal fails.

## Delayed goals

- Feature slug: `delayed-goals`
- Support: built in
- Reference: https://us.swi-prolog.org/pldoc/doc_for?object=freeze%2F2

Suspend a predicate until a variable becomes sufficiently instantiated.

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
