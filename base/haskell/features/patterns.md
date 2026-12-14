# Haskell Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Lazy patterns

- Feature slug: `lazy-patterns`
- Support: built in

Defer checking a pattern until a binding is demanded.

## Pattern synonyms

- Feature slug: `pattern-synonyms`
- Support: built in
- Reference: https://ghc.gitlab.haskell.org/ghc/doc/users_guide/exts/pattern_synonyms.html

Give reusable patterns a constructor-like interface.

## View patterns

- Feature slug: `view-patterns`
- Support: built in
- Reference: https://ghc.gitlab.haskell.org/ghc/doc/users_guide/exts/view_patterns.html

Compute a projection before matching its result.

## Alias patterns

- Feature slug: `alias-patterns`
- Support: built in

Bind an entire matched value alongside its parts.

## Constructor patterns

- Feature slug: `constructor-patterns`
- Support: built in

Select an alternative and unpack its arguments.

## Exhaustiveness checking

- Feature slug: `exhaustiveness-checking`
- Support: built in

Diagnose missing cases in a match.

## Irrefutable pattern checks

- Feature slug: `irrefutable-pattern-checks`
- Support: built in

Restrict ordinary bindings to patterns that always match.

## Literal patterns

- Feature slug: `literal-patterns`
- Support: built in

Select a branch by a constant value.

## Or patterns

- Feature slug: `or-patterns`
- Support: built in

Share a branch across alternative patterns.

## Pattern guards

- Feature slug: `pattern-guards`
- Support: built in

Add a boolean condition after structural matching.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in

Decompose structured values and branch exhaustively over data shapes.

## Sequence patterns

- Feature slug: `sequence-patterns`
- Support: built in

Match ordered components with optional variable length parts.

## Wildcard patterns

- Feature slug: `wildcard-patterns`
- Support: built in

Accept any input and discard it.
