# Go Binding

Variable scoping assignment destructuring and lexical visibility.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Compound assignment

- Feature slug: `compound-assignment`
- Support: built in

Combine an operation and assignment with a single evaluation of the target location.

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

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: unsupported

Bind a result within a larger expression.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported
- Reference: https://go.dev/doc/

Variables are mutable by default while const applies only to compile-time constants.

```go
const DefaultPort = 8080

limit := 64
limit = 128
```
