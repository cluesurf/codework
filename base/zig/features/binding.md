# Zig Binding

Variable scoping assignment destructuring and lexical visibility.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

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

## Unused binding diagnostics

- Feature slug: `unused-binding-diagnostics`
- Support: built in

Reject or warn on unused variables and imports as part of language semantics.
