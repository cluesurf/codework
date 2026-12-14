# Zig Types

Static and dynamic typing inference narrowing and type computation.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Non-empty and bounded numeric types

- Feature slug: `non-empty-and-bounded-numeric-types`
- Support: built in

Constrain integer ranges or non-empty intervals directly within declared types.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Optional ?T types checked before unwrap via if (val) |v| or orelse.

```rust
fn PatchField(comptime T: type) type {
    return union(enum) {
        keep,
        clear,
        set: T,
    };
}
```

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Static typing with compile-time type evaluation.

```rust
fn isValidPort(port: u16) bool {
    return port >= 1;
}
```

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Result-location inference for literals, enums, and local const bindings.

```rust
const ports = [_]u16{ 80, 443, 8080 };
const entry = .{ .port = ports[1], .secure = true };
```
