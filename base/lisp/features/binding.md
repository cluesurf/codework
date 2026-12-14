# Lisp Binding

Variable scoping assignment destructuring and lexical visibility.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Dynamic scope

- Feature slug: `dynamic-scope`
- Support: built in

Resolve a binding from the active call chain.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Recursive bindings

- Feature slug: `recursive-bindings`
- Support: built in

Make definitions visible within their own initializers.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Shadowing

- Feature slug: `shadowing`
- Support: built in

Introduce a new binding with an existing spelling.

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
