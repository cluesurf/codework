# c6 Errors

Failure representation propagation cleanup and recovery protocols.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Schedule cleanup for scope or function exit.

## Error only defer

- Feature slug: `error-only-defer`
- Support: built in
- Reference: https://ziglang.org/documentation/master/index.html

Schedule cleanup only when returning an error.

## Error unions

- Feature slug: `error-unions`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Pair a payload type with a set of possible errors.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Track recoverable failure types explicitly across function call boundaries.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported
- Reference: https://github.com/c6lang/c6#readme

Transfer a failure to a dynamically enclosing handler.
