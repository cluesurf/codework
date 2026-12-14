# Prolog Logic

Unification backtracking constraint solving and nondeterminism.

## Backtracking

- Feature slug: `backtracking`
- Support: built in

Return to an earlier choice when a later goal fails.

## Cut

- Feature slug: `cut`
- Support: built in

Commit to choices made since entering a predicate.

## Definite clause grammars

- Feature slug: `definite-clause-grammars`
- Support: built in

Translate grammar rules into predicates over remaining input.

## Delayed goals

- Feature slug: `delayed-goals`
- Support: built in
- Reference: https://us.swi-prolog.org/pldoc/doc_for?object=freeze%2F2

Suspend a predicate until a variable becomes sufficiently instantiated.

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

## Constraint propagation

- Feature slug: `constraint-propagation`
- Support: library

Add implied constraints while keeping matched constraints.

## Constraint simplification

- Feature slug: `constraint-simplification`
- Support: library

Replace matched constraints with an equivalent simpler body.

## Simpagation

- Feature slug: `simpagation`
- Support: library

Keep some matched constraints while replacing others.

## Finite domain constraints

- Feature slug: `finite-domain-constraints`
- Support: library

Restrict integer variables and propagate consistency before enumeration.

## Mode declarations

- Feature slug: `mode-declarations`
- Support: workaround

Specify required and resulting instantiation of predicate arguments.
