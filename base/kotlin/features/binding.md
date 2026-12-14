# Kotlin Binding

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

## Implicit receiver

- Feature slug: `implicit-receiver`
- Support: built in

Resolve member names against an enclosing object.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parameter destructuring

- Feature slug: `parameter-destructuring`
- Support: built in

Unpack records tuples or arrays directly inside function parameter lists.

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

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: workaround
- Reference: https://kotlinlang.org/docs/home.html

Distinct val (read-only) and var (mutable) keywords with read-only collection views.

```kotlin
val defaultPort = 8080
val ports: List<Int> = listOf(80, 443)
var activePort = defaultPort
```

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: unsupported

Bind a result within a larger expression.
