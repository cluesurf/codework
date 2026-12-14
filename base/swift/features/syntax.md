# Swift Syntax

Source grammar delimiters identifiers operators and notation.

## Type directed dot shorthand

- Feature slug: `type-directed-dot-shorthand`
- Support: built in

Omit the enclosing enum or namespace name when target type determines a member.

## Automatic semicolon insertion

- Feature slug: `automatic-semicolon-insertion`
- Support: built in

Infer statement boundaries from tokens and line breaks.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Contextual keywords

- Feature slug: `contextual-keywords`
- Support: built in

Reserve a word only in specific syntactic positions.

## Custom precedence

- Feature slug: `custom-precedence`
- Support: built in

Declare how user operators group with surrounding expressions.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Escaped identifiers

- Feature slug: `escaped-identifiers`
- Support: built in

Allow keywords to serve as names using special delimiters.

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Nested block comments

- Feature slug: `nested-block-comments`
- Support: built in

Balance opening and closing comment delimiters inside comments.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Unicode identifiers

- Feature slug: `unicode-identifiers`
- Support: built in

Allow letters outside ASCII in names.

## Keyword delimited blocks

- Feature slug: `keyword-delimited-blocks`
- Support: unsupported

Close compound blocks with explicit end keywords instead of braces or indentation.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://docs.swift.org/swift-book/

Curly-brace delimited blocks without mandatory semicolons.

```swift
func isValidPort(_ port: UInt16) -> Bool {
    port > 0
}
```
