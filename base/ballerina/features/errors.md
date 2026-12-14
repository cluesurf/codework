# Ballerina Errors

Failure representation propagation cleanup and recovery protocols.

## Error unions

- Feature slug: `error-unions`
- Support: built in

Pair a payload type with a set of possible errors.

## Error values

- Feature slug: `error-values`
- Support: built in

Propagate failures through ordinary formula values.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Panic recovery

- Feature slug: `panic-recovery`
- Support: built in

Intercept an unwinding panic from deferred code.

## Propagation operator

- Feature slug: `propagation-operator`
- Support: built in

Unwrap success or return a failure early.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in

Track recoverable failure types explicitly across function call boundaries.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.
