# Swift Syntax

Source grammar delimiters identifiers operators and notation.

## Type directed dot shorthand

- Feature slug: `type-directed-dot-shorthand`
- Support: built in

Omit the enclosing enum or namespace name when target type determines a member.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Custom precedence

- Feature slug: `custom-precedence`
- Support: built in

Declare how user operators group with surrounding expressions.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Nested block comments

- Feature slug: `nested-block-comments`
- Support: built in

Balance opening and closing comment delimiters inside comments.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Unicode identifiers

- Feature slug: `unicode-identifiers`
- Support: built in

Allow letters outside ASCII in names.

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
