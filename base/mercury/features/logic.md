# Mercury Logic

Unification backtracking constraint solving and nondeterminism.

## Determinism declarations

- Feature slug: `determinism-declarations`
- Support: built in
- Reference: https://www.mercurylang.org/information/doc-release/mercury_ref/Determinism-categories.html

Constrain how many solutions a procedure can produce.

## Mode declarations

- Feature slug: `mode-declarations`
- Support: built in

Specify required and resulting instantiation of predicate arguments.

## Unique modes

- Feature slug: `unique-modes`
- Support: built in
- Reference: https://www.mercurylang.org/information/doc-latest/reference_manual.pdf#page=69

Track uniqueness of an argument through a predicate call.

## Backtracking

- Feature slug: `backtracking`
- Support: built in

Return to an earlier choice when a later goal fails.

## Definite clause grammars

- Feature slug: `definite-clause-grammars`
- Support: built in

Translate grammar rules into predicates over remaining input.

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

## Cut

- Feature slug: `cut`
- Support: unsupported

Commit to choices made since entering a predicate.
