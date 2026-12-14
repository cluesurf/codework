# Rust Syntax

Source grammar delimiters identifiers operators and notation.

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

## Nested block comments

- Feature slug: `nested-block-comments`
- Support: built in

Balance opening and closing comment delimiters inside comments.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://doc.rust-lang.org/book/

Curly-brace delimited blocks with explicit semicolons.

```rust
fn is_valid_port(port: u16) -> bool {
    if port > 0 {
        true
    } else {
        false
    }
}
```
