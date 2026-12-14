# D Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Error only defer

- Feature slug: `error-only-defer`
- Support: built in
- Reference: https://ziglang.org/documentation/master/index.html

Schedule cleanup only when returning an error.

## Exception chaining

- Feature slug: `exception-chaining`
- Support: built in

Retain the triggering exception on a new failure.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Result types

- Feature slug: `result-types`
- Support: unsupported

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: unsupported

Track recoverable failure types explicitly across function call boundaries.
