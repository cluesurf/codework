# miniKanren Binding

Variable scoping assignment destructuring and lexical visibility.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: built in

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in

Make declared variables read-only unless mutability is requested explicitly.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Single assignment variables

- Feature slug: `single-assignment-variables`
- Support: built in

Allow a variable to acquire one consistent value.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: unsupported

Replace the current value of a mutable binding.
