# Zig Binding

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

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Compiler enforces const whenever a binding is never mutated.

```rust
const default_port: u16 = 8080;
var current_port: u16 = default_port;
current_port = 8443;
```

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Thread local storage

- Feature slug: `thread-local-storage`
- Support: built in

Give each thread an independent instance of a variable.

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Shadowing

- Feature slug: `shadowing`
- Support: unsupported

Introduce a new binding with an existing spelling.
