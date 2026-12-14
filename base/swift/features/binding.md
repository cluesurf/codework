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

## Definite assignment

- Feature slug: `definite-assignment`
- Support: built in

Check all relevant paths initialize a variable before reading it.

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

## Task local binding

- Feature slug: `task-local-binding`
- Support: built in

Propagate scoped values along task execution.
