# F* Effects

Purity algebraic effects handlers linear and substructural resources.

## State thread encapsulation

- Feature slug: `state-thread-encapsulation`
- Support: built in

Hide local mutation behind a universally quantified state token.

## Effect annotations

- Feature slug: `effect-annotations`
- Support: built in

Describe permitted effects in a signature.

## Pure functions

- Feature slug: `pure-functions`
- Support: built in

Restrict observable effects through the type system.

## Linear types

- Feature slug: `linear-types`
- Support: library
- Reference: https://austral-lang.org/spec/spec.html

Require a resource to be consumed exactly once on relevant paths.

## Algebraic effects

- Feature slug: `algebraic-effects`
- Support: workaround
- Reference: https://koka-lang.github.io/

Define operations whose interpretations are supplied by surrounding handlers.
