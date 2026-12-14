# Rust Effects

Purity algebraic effects handlers linear and substructural resources.

## Affine ownership

- Feature slug: `affine-ownership`
- Support: built in

Permit discarding a resource while preventing implicit duplication.

## Algebraic effects

- Feature slug: `algebraic-effects`
- Support: unsupported
- Reference: https://koka-lang.github.io/

Define operations whose interpretations are supplied by surrounding handlers.

## Linear types

- Feature slug: `linear-types`
- Support: unsupported
- Reference: https://austral-lang.org/spec/spec.html

Require a resource to be consumed exactly once on relevant paths.

## Pure functions

- Feature slug: `pure-functions`
- Support: unsupported

Restrict observable effects through the type system.
