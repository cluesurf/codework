# Gleam Syntax

Source grammar delimiters identifiers operators and notation.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://tour.gleam.run

Curly-brace delimited blocks without semicolons.

```rust
pub fn is_valid_port(port: Int) -> Bool {
  port >= 1 && port <= 65535
}
```
