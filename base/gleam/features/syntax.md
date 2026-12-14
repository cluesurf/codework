# Gleam Syntax

Source grammar delimiters identifiers operators and notation.

## Pipeline topic placeholder

- Feature slug: `pipeline-topic-placeholder`
- Support: built in

Refer explicitly to the piped value inside an arbitrary position of the next expression.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Expression oriented grammar

- Feature slug: `expression-oriented-grammar`
- Support: built in

Allow blocks conditionals and loops to produce values without statement barriers.

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Pipeline operator

- Feature slug: `pipeline-operator`
- Support: built in

Feed a result into the next call.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Keyword delimited blocks

- Feature slug: `keyword-delimited-blocks`
- Support: unsupported

Close compound blocks with explicit end keywords instead of braces or indentation.

## S-expressions

- Feature slug: `s-expressions`
- Support: unsupported

Represent nested applications with delimited lists.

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
