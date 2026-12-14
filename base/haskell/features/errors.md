# Haskell Errors

Failure representation propagation cleanup and recovery protocols.

## Exception handling expressions

- Feature slug: `exception-handling-expressions`
- Support: built in

Compute a value from either a protected expression or an exception handler.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in

Track recoverable failure types explicitly across function call boundaries.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: workaround

Warn or fail when a caller silently ignores a returned error or critical value.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.
