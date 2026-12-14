# Datalog Logic

Unification backtracking constraint solving and nondeterminism.

## Logic variables

- Feature slug: `logic-variables`
- Support: built in

Represent unknown values to be determined through constraints.

## Negation as failure

- Feature slug: `negation-as-failure`
- Support: built in

Succeed when an attempted goal finitely fails.

## Tabling

- Feature slug: `tabling`
- Support: built in

Memoize subgoals and share discovered answers.

## Unification

- Feature slug: `unification`
- Support: built in

Find compatible bindings that make terms equal.

## Backtracking

- Feature slug: `backtracking`
- Support: workaround

Return to an earlier choice when a later goal fails.

## Cut

- Feature slug: `cut`
- Support: unsupported

Commit to choices made since entering a predicate.
