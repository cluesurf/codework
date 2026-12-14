# xBase Binding

Variable scoping assignment destructuring and lexical visibility.

## Compound assignment

- Feature slug: `compound-assignment`
- Support: built in

Combine an operation and assignment with a single evaluation of the target location.

## Dynamic scope

- Feature slug: `dynamic-scope`
- Support: built in

Resolve a binding from the active call chain.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: workaround

Associate a name with a compile time constant.

## Block scope

- Feature slug: `block-scope`
- Support: unsupported

Limit a binding to a syntactic block.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
