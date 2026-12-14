# Clojure Binding

Variable scoping assignment destructuring and lexical visibility.

## Dynamic parameters

- Feature slug: `dynamic-parameters`
- Support: built in

Install temporary values visible to calls within a dynamic extent.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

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

## Parameter destructuring

- Feature slug: `parameter-destructuring`
- Support: built in

Unpack records tuples or arrays directly inside function parameter lists.

## Rest binding

- Feature slug: `rest-binding`
- Support: built in

Collect unmatched elements in one binding.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: unsupported

Replace the current value of a mutable binding.
