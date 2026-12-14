# Term Generics

Parametric polymorphism constraints variance and type classes.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://term.surf/guides

Indented suit declarations inside form and task blocks.

```tree
form cache-entry
  suit k
  suit v
  link key, like k
  link value, like v
  link expires-at, like number
```

Tradeoff: Takes more vertical lines than inline <K, V> syntax.
