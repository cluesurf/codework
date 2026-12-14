# Term Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://term.surf/guides

Exhaustive fork case branching over algebraic forms.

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
