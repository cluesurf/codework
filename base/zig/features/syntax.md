# Zig Syntax

Source grammar delimiters identifiers operators and notation.

## Type directed dot shorthand

- Feature slug: `type-directed-dot-shorthand`
- Support: built in

Omit the enclosing enum or namespace name when target type determines a member.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Escaped identifiers

- Feature slug: `escaped-identifiers`
- Support: built in

Allow keywords to serve as names using special delimiters.

## Expression oriented grammar

- Feature slug: `expression-oriented-grammar`
- Support: built in

Allow blocks conditionals and loops to produce values without statement barriers.

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Nested block comments

- Feature slug: `nested-block-comments`
- Support: unsupported

Balance opening and closing comment delimiters inside comments.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://ziglang.org/documentation/master/

Curly-brace delimited blocks with explicit semicolons.

```rust
fn maxPort(a: u16, b: u16) u16 {
    return if (a > b) a else b;
}
```
