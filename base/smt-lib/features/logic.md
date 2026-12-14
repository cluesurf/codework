# SMT-LIB Logic

Unification backtracking constraint solving and nondeterminism.

## Constraint propagation

- Feature slug: `constraint-propagation`
- Support: built in

Add implied constraints while keeping matched constraints.

## Constraint simplification

- Feature slug: `constraint-simplification`
- Support: built in

Replace matched constraints with an equivalent simpler body.

## Decision variables

- Feature slug: `decision-variables`
- Support: built in

Declare unknowns whose values a solver must choose.

## Finite domain constraints

- Feature slug: `finite-domain-constraints`
- Support: built in

Restrict integer variables and propagate consistency before enumeration.

## Optimization goals

- Feature slug: `optimization-goals`
- Support: library

Select satisfying assignments minimizing or maximizing an expression.
