# Zig Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Exhaustiveness checking

- Feature slug: `exhaustiveness-checking`
- Support: built in

Diagnose missing cases in a match.

## Literal patterns

- Feature slug: `literal-patterns`
- Support: built in

Select a branch by a constant value.

## Or patterns

- Feature slug: `or-patterns`
- Support: built in

Share a branch across alternative patterns.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Exhaustive switch over enums, tagged unions, and integer ranges.

```rust
fn PatchField(comptime T: type) type {
    return union(enum) {
        keep,
        clear,
        set: T,
    };
}
```

## Range patterns

- Feature slug: `range-patterns`
- Support: built in

Select values in a compile time interval.

## Wildcard patterns

- Feature slug: `wildcard-patterns`
- Support: built in

Accept any input and discard it.
