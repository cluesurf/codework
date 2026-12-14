# Tree-sitter grammar Binding

Variable scoping assignment destructuring and lexical visibility.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Recursive bindings

- Feature slug: `recursive-bindings`
- Support: built in

Make definitions visible within their own initializers.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
