# Zig Generics

Parametric polymorphism constraints variance and type classes.

## First class module generics

- Feature slug: `first-class-module-generics`
- Support: built in

Unify modules and core language types so generic abstraction uses one mechanism.

## Const generics

- Feature slug: `const-generics`
- Support: built in

Pass compile time values as generic arguments.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

comptime functions returning struct or union types.

```rust
fn CacheEntry(comptime K: type, comptime V: type) type {
    return struct {
        key: K,
        value: V,
        expires_at: u64,
    };
}
```

Tradeoff: Type checking of generic bodies happens upon instantiation rather than definition.

## Monomorphization

- Feature slug: `monomorphization`
- Support: built in

Compile generic code into specialized machine code for each concrete type argument.

## Type classes

- Feature slug: `type-classes`
- Support: unsupported

Resolve overloaded operations through instances.
