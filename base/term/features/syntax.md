# Term Syntax

Source grammar delimiters identifiers operators and notation.

## Embedded foreign code blocks

- Feature slug: `embedded-foreign-code-blocks`
- Support: built in

Embed verbatim target-language blocks inside host declarations.

## Contextual keywords

- Feature slug: `contextual-keywords`
- Support: built in

Reserve a word only in specific syntactic positions.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Expression oriented grammar

- Feature slug: `expression-oriented-grammar`
- Support: built in

Allow blocks conditionals and loops to produce values without statement barriers.

## Kebab case identifiers

- Feature slug: `kebab-case-identifiers`
- Support: built in

Permit hyphens inside ordinary identifier names without confusion with subtraction.

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Prefix application

- Feature slug: `prefix-application`
- Support: built in

Place an operator before its operands.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: built in
- Reference: https://term.surf/guides

Uniform 2-space indentation tree with zero braces or semicolons.

```tree
form cache-entry
  head k
  head v
  link key, like k
  link value, like v
  link expires-at, like number
```

Tradeoff: Requires strict 2-space discipline and explicit commas for sibling arguments on one line.

## Unicode identifiers

- Feature slug: `unicode-identifiers`
- Support: built in

Allow letters outside ASCII in names.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: unsupported

Group statements and declarations with explicit curly braces.

## Keyword delimited blocks

- Feature slug: `keyword-delimited-blocks`
- Support: unsupported

Close compound blocks with explicit end keywords instead of braces or indentation.

## S-expressions

- Feature slug: `s-expressions`
- Support: unsupported

Represent nested applications with delimited lists.
