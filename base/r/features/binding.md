# R Binding

Variable scoping assignment destructuring and lexical visibility.

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: built in

Bind a result within a larger expression.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Nonlocal rebinding

- Feature slug: `nonlocal-rebinding`
- Support: built in

Explicitly update an enclosing function binding.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Block scope

- Feature slug: `block-scope`
- Support: unsupported

Limit a binding to a syntactic block.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: unsupported

Associate a name with a compile time constant.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported

Make declared variables read-only unless mutability is requested explicitly.
