# Rust Binding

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
- Reference: https://doc.rust-lang.org/book/

let bindings are immutable unless marked let mut.

```rust
let limit = 64;
let mut count = 0;
count += 1;
```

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

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Thread local storage

- Feature slug: `thread-local-storage`
- Support: library

Give each thread an independent instance of a variable.
