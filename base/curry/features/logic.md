# Curry Logic

Unification backtracking constraint solving and nondeterminism.

## Call time choice

- Feature slug: `call-time-choice`
- Support: built in
- Reference: https://www.curry-lang.org/docs/report/versions/report_2014_02_27.pdf#page=8

Share one nondeterministic argument choice across its uses.

## Constraint unification

- Feature slug: `constraint-unification`
- Support: built in
- Reference: https://cuelang.org/docs/tour/basics/unification/

Combine repeated field constraints and reject incompatible values.

## Narrowing

- Feature slug: `narrowing`
- Support: built in
- Reference: https://www.curry-lang.org/documentation/features/

Choose free variable bindings that enable functional reduction.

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
