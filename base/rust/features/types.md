# Rust Types

Static and dynamic typing inference narrowing and type computation.

## Levity and representation polymorphism

- Feature slug: `levity-and-representation-polymorphism`
- Support: built in

Abstract polymorphic code over boxed unboxed and different-sized memory representations.

## Literal coercion by target type

- Feature slug: `literal-coercion-by-target-type`
- Support: built in

Resolve untyped numeric constants using their destination type.

## Self types

- Feature slug: `self-types`
- Support: built in

Constrain the receiver required by a reusable trait.

## Typestate checking

- Feature slug: `typestate-checking`
- Support: built in

Encode valid protocol state transitions directly in static object or value types.

## Zero sized types

- Feature slug: `zero-sized-types`
- Support: built in

Represent compile-time markers and unit payloads with zero runtime storage footprint.

## Bidirectional checking

- Feature slug: `bidirectional-checking`
- Support: built in

Alternate between synthesizing types and checking expected types.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

## Local inference

- Feature slug: `local-inference`
- Support: built in

Infer a binding type from its initializer and context.

## Nominal compatibility

- Feature slug: `nominal-compatibility`
- Support: built in

Use declared type identity to determine compatibility.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Option<T> replaces null in safe Rust.

```rust
enum PatchField<T> {
    Keep,
    Clear,
    Set(T),
}

struct UserPatch {
    nickname: PatchField<String>,
}
```

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Hindley-Milner local inference with explicit function signatures.

```rust
fn total_bytes(chunks: &[u64]) -> u64 {
    chunks.iter().sum()
}

let size: u64 = total_bytes(&[128, 256, 512]);
```

Tradeoff: Explicit trait bounds and signatures require upfront typing compared with dynamic scripting languages.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Bidirectional local type inference inside function bodies.

```rust
let mut ports = Vec::new();
ports.push(8080u16);
let doubled: Vec<_> = ports.iter().map(|p| p * 2).collect();
```

Tradeoff: Ambiguous generic targets such as collect() occasionally need a turbofish or partial type hint.

## Unit type

- Feature slug: `unit-type`
- Support: built in

Represent completion with one uninformative value.

## Distinct wrappers

- Feature slug: `distinct-wrappers`
- Support: workaround

Give a representation a new static identity.

## Implicit conversions

- Feature slug: `implicit-conversions`
- Support: unsupported

Insert a conversion selected by typing rules.

## Nullable types

- Feature slug: `nullable-types`
- Support: unsupported

Distinguish references that permit null.

## Union types

- Feature slug: `union-types`
- Support: unsupported

Accept values from any listed alternative.
