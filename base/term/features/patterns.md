# Term Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Constructor patterns

- Feature slug: `constructor-patterns`
- Support: built in

Select an alternative and unpack its arguments.

## Exhaustiveness checking

- Feature slug: `exhaustiveness-checking`
- Support: built in

Diagnose missing cases in a match.

## Literal patterns

- Feature slug: `literal-patterns`
- Support: built in

Select a branch by a constant value.

## Or patterns

- Feature slug: `or-patterns`
- Support: built in

Share a branch across alternative patterns.

## Pattern guards

- Feature slug: `pattern-guards`
- Support: built in

Add a boolean condition after structural matching.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://term.surf/guides

Exhaustive sift case branching over algebraic forms.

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

## Wildcard patterns

- Feature slug: `wildcard-patterns`
- Support: built in

Accept any input and discard it.
