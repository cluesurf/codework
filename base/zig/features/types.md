# Zig Types

Static and dynamic typing inference narrowing and type computation.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Non-empty and bounded numeric types

- Feature slug: `non-empty-and-bounded-numeric-types`
- Support: built in

Constrain integer ranges or non-empty intervals directly within declared types.

## Non-null assertions

- Feature slug: `non-null-assertions`
- Support: built in

Treat an optional value as present at an explicit use.

## Null coalescing

- Feature slug: `null-coalescing`
- Support: built in

Provide a fallback specifically for absence.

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

## Nullable types

- Feature slug: `nullable-types`
- Support: built in

Distinguish references that permit null.

## Opaque aliases

- Feature slug: `opaque-aliases`
- Support: built in
- Reference: https://docs.scala-lang.org/scala3/book/types-opaque-types.html

Expose abstract identity outside a defining scope.

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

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

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Result-location inference for literals, enums, and local const bindings.

```rust
const ports = [_]u16{ 80, 443, 8080 };
const entry = .{ .port = ports[1], .secure = true };
```

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.
