# Term Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://term.surf/guides

Exhaustive sift case branching over algebraic forms.

```tree
form port-fault
  case invalid-number
  case out-of-range

task parse-port
  take raw, like text
  like result number, port-fault
  firm parsed, parse-number(raw)
  sift parsed
    case ok
      link value
      back check-range(value)
    case err
      back make err, make invalid-number
```
