# Term Errors

Failure representation propagation cleanup and recovery protocols.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://term.surf/guides

Explicit result(ok, err) values without hidden exceptions.

```tree
form port-error
  case invalid-number
  case out-of-range

task parse-port
  take raw, like text
  like result(number, port-error)
  save parsed, parse-number(raw)
  fork test(parsed)
    case ok, value
      back check-range(value)
    case err
      back make err, make invalid-number
```
