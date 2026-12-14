# Common Lisp Binding

Variable scoping assignment destructuring and lexical visibility.

## Dynamic parameters

- Feature slug: `dynamic-parameters`
- Support: built in

Install temporary values visible to calls within a dynamic extent.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: built in

Associate a name with a compile time constant.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Dynamic scope

- Feature slug: `dynamic-scope`
- Support: built in

Resolve a binding from the active call chain.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parallel assignment

- Feature slug: `parallel-assignment`
- Support: built in

Evaluate right sides before writing multiple destinations.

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

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.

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
