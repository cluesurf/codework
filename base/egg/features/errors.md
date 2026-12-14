# Egg Errors

Failure representation propagation cleanup and recovery protocols.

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

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in

Track recoverable failure types explicitly across function call boundaries.

## Unreachable expressions

- Feature slug: `unreachable-expressions`
- Support: built in

Mark a control path as impossible.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.
