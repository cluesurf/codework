# C3 Errors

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

## Error unions

- Feature slug: `error-unions`
- Support: built in

Pair a payload type with a set of possible errors.

## Propagation operator

- Feature slug: `propagation-operator`
- Support: built in

Unwrap success or return a failure early.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in

Track recoverable failure types explicitly across function call boundaries.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.
