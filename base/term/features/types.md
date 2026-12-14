# Term Types

Static and dynamic typing inference narrowing and type computation.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://term.surf/guides

Explicit optional forms with zero unchecked null.

```tree
form patch-field
  suit t
  case keep
  case clear
  case set
    link value, like t

form user-patch
  link nickname, like patch-field text
```

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://term.surf/guides

Static type checking with Quantitative Type Theory usage tracking.

```tree
task format-endpoint
  take host, like text
  take port, like number
  like text
  back 'https://{host}:{port}'
```

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://term.surf/guides

Local binding inference with explicit task and form signatures.

```tree
task defaults
  like hash text, number
  firm table
    make hash
      save 'limit', 10
  back table
```
