# Term Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://term.surf/guides

Explicit tagged outcome variants handled without hidden exceptions.

```tree
form port-outcome
  case valid-port
    link value, like number
  case invalid-number
  case out-of-range

task check-port
  take port, like number
  like port-outcome
  fork test, and(is-minimum(port, 1), is-maximum(port, 65535))
    hold
      back make valid-port, bind value, port
    miss
      back make out-of-range

task describe-port
  take outcome, like port-outcome
  like text
  sift outcome
    case valid-port
      link value
      back 'port {value}'
    case invalid-number
      back 'invalid number'
    case out-of-range
      back 'out of range'
```

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.
