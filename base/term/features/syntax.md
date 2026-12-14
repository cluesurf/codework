# Term Syntax

Source grammar delimiters identifiers operators and notation.

## Embedded foreign code blocks

- Feature slug: `embedded-foreign-code-blocks`
- Support: built in

Embed verbatim target-language blocks inside host declarations.

## Kebab case identifiers

- Feature slug: `kebab-case-identifiers`
- Support: built in

Permit hyphens inside ordinary identifier names without confusion with subtraction.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: built in
- Reference: https://term.surf/guides

Uniform 2-space indentation tree with zero braces or semicolons.

```tree
form cache-entry
  suit k
  suit v
  link key, like k
  link value, like v
  link expires-at, like number
```

Tradeoff: Requires strict 2-space discipline and explicit commas for sibling arguments on one line.
