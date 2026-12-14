# Forth Binding

Variable scoping assignment destructuring and lexical visibility.

## Dictionary stack lookup

- Feature slug: `dictionary-stack-lookup`
- Support: built in

Resolve names by searching a mutable stack of dictionaries.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: built in

Associate a name with a compile time constant.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: workaround

Resolve free names using surrounding source scopes.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
