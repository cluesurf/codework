# C++ Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Unreachable expressions

- Feature slug: `unreachable-expressions`
- Support: built in

Mark a control path as impossible.

## Exception chaining

- Feature slug: `exception-chaining`
- Support: library

Retain the triggering exception on a new failure.

## Result types

- Feature slug: `result-types`
- Support: library

Represent success and failure as tagged alternatives.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: unsupported

Run cleanup on normal and exceptional exits.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: unsupported

Track recoverable failure types explicitly across function call boundaries.
