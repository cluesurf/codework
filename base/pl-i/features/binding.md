# PL/I Binding

Variable scoping assignment destructuring and lexical visibility.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: built in

Associate a name with a compile time constant.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parallel assignment

- Feature slug: `parallel-assignment`
- Support: built in

Evaluate right sides before writing multiple destinations.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
