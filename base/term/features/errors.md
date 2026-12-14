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

Explicit result ok, err values without hidden exceptions.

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
