# Zig Data

Composite structures algebraic sums memory layouts and properties.

## Niche memory optimization

- Feature slug: `niche-memory-optimization`
- Support: built in

Reuse invalid bit patterns of inner types to store enum discriminants with zero extra bytes.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

union(enum) with exhaustive switch.

```rust
fn PatchField(comptime T: type) type {
    return union(enum) {
        keep,
        clear,
        set: T,
    };
}
```

## Alignment controls

- Feature slug: `alignment-controls`
- Support: built in

Specify a required storage alignment.

## Anonymous records

- Feature slug: `anonymous-records`
- Support: built in

Construct a structural record without declaring a named type.

## Bit fields

- Feature slug: `bit-fields`
- Support: built in

Assign a specific bit width to a stored member.

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

## Packed records

- Feature slug: `packed-records`
- Support: built in

Reduce automatic padding between fields.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Tagged unions

- Feature slug: `tagged-unions`
- Support: built in

Associate alternative specific payloads with tags.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Untagged unions

- Feature slug: `untagged-unions`
- Support: built in

Overlay several representations in the same storage.

## Structure of arrays layout

- Feature slug: `structure-of-arrays-layout`
- Support: library

Store arrays of records as separate contiguous field columns directly in language syntax.
