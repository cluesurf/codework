# Zig Patterns

Structural matching guards exhaustiveness and custom recognizers.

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
