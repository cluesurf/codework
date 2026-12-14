# Koka Effects

Purity algebraic effects handlers linear and substructural resources.

## Algebraic effects

- Feature slug: `algebraic-effects`
- Support: built in
- Reference: https://koka-lang.github.io/

Define operations whose interpretations are supplied by surrounding handlers.

## Duplicate effect labels

- Feature slug: `duplicate-effect-labels`
- Support: built in
- Reference: https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/koka-effects-2013.pdf#page=1

Allow repeated effects in rows for nested handling.

## Effect row polymorphism

- Feature slug: `effect-row-polymorphism`
- Support: built in

Abstract over additional effects of a callback.

## One shot continuations

- Feature slug: `one-shot-continuations`
- Support: built in

Allow a captured continuation to be consumed at most once.

## Resumptions

- Feature slug: `resumptions`
- Support: built in

Give an operation handler access to the suspended computation.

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
