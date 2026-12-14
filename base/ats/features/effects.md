# ATS Effects

Purity algebraic effects handlers linear and substructural resources.

## Linear types

- Feature slug: `linear-types`
- Support: built in
- Reference: https://austral-lang.org/spec/spec.html

Require a resource to be consumed exactly once on relevant paths.

## Uniqueness types

- Feature slug: `uniqueness-types`
- Support: built in

Prove a value is unshared to permit destructive update.

## Effect annotations

- Feature slug: `effect-annotations`
- Support: built in

Describe permitted effects in a signature.

## Pure functions

- Feature slug: `pure-functions`
- Support: built in

Restrict observable effects through the type system.

## Affine ownership

- Feature slug: `affine-ownership`
- Support: workaround

Permit discarding a resource while preventing implicit duplication.
