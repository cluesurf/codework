# Haskell Effects

Purity algebraic effects handlers linear and substructural resources.

## Linear types

- Feature slug: `linear-types`
- Support: built in
- Reference: https://austral-lang.org/spec/spec.html

Require a resource to be consumed exactly once on relevant paths.

## State thread encapsulation

- Feature slug: `state-thread-encapsulation`
- Support: built in

Hide local mutation behind a universally quantified state token.

## World token

- Feature slug: `world-token`
- Support: built in

Thread a unique representation of external state through pure code.

## Pure functions

- Feature slug: `pure-functions`
- Support: built in

Restrict observable effects through the type system.

## Algebraic effects

- Feature slug: `algebraic-effects`
- Support: library
- Reference: https://koka-lang.github.io/

Define operations whose interpretations are supplied by surrounding handlers.
