# Racket Binding

Variable scoping assignment destructuring and lexical visibility.

## Dynamic parameters

- Feature slug: `dynamic-parameters`
- Support: built in

Install temporary values visible to calls within a dynamic extent.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Recursive bindings

- Feature slug: `recursive-bindings`
- Support: built in

Make definitions visible within their own initializers.

## Rest binding

- Feature slug: `rest-binding`
- Support: built in

Collect unmatched elements in one binding.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Shadowing

- Feature slug: `shadowing`
- Support: built in

Introduce a new binding with an existing spelling.

## Thread local storage

- Feature slug: `thread-local-storage`
- Support: built in

Give each thread an independent instance of a variable.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: workaround

Make declared variables read-only unless mutability is requested explicitly.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: unsupported

Associate a name with a compile time constant.
