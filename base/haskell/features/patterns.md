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

## Pattern guards

- Feature slug: `pattern-guards`
- Support: built in

Add a boolean condition after structural matching.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://www.haskell.org/documentation/

Decompose structured values and branch exhaustively over data shapes.
