# Alma-0 Logic

Unification backtracking constraint solving and nondeterminism.

## Goal directed evaluation

- Feature slug: `goal-directed-evaluation`
- Support: built in

Request further results of an expression when surrounding evaluation fails.

## Reversible assignment

- Feature slug: `reversible-assignment`
- Support: built in
- Reference: https://www2.cs.arizona.edu/icon/ftp/doc/gb1up.pdf#page=41

Restore a previous variable value on backtracking.

## Backtracking

- Feature slug: `backtracking`
- Support: built in

Return to an earlier choice when a later goal fails.

## Cut

- Feature slug: `cut`
- Support: built in

Commit to choices made since entering a predicate.

## Logic variables

- Feature slug: `logic-variables`
- Support: built in

Represent unknown values to be determined through constraints.

## Unification

- Feature slug: `unification`
- Support: built in

Find compatible bindings that make terms equal.
