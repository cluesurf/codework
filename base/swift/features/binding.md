# Swift Binding

Variable scoping assignment destructuring and lexical visibility.

## Implicit context system

- Feature slug: `implicit-context-system`
- Support: built in
- Reference: https://odin-lang.org/docs/overview/#implicit-context-system

Pass ambient execution context such as allocators and loggers implicitly across calls.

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

## Definite assignment

- Feature slug: `definite-assignment`
- Support: built in

Check all relevant paths initialize a variable before reading it.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: built in

Forbid reassignment of a bound name.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

let bindings and value-semantic structs prevent accidental mutation.

```swift
let ports = [80, 443]
var activePorts = ports
activePorts.append(8080)
```

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Shadowing

- Feature slug: `shadowing`
- Support: built in

Introduce a new binding with an existing spelling.

## Task local binding

- Feature slug: `task-local-binding`
- Support: built in

Propagate scoped values along task execution.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: unsupported

Bind a result within a larger expression.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: unsupported

Associate a name with a compile time constant.
