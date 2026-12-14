# Term Data

Composite structures algebraic sums memory layouts and properties.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://term.surf/guides

Tagged case variants with exhaustive fork matching.

```tree
form patch-field
  head t
  case keep
  case clear
  case set
    link value, like t

form user-patch
  link nickname, like patch-field(text)
```
