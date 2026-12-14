# Raku Errors

Failure representation propagation cleanup and recovery protocols.

## Nonunwinding condition handlers

- Feature slug: `nonunwinding-condition-handlers`
- Support: built in

Inspect a signaled condition while recovery points remain active.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Error only defer

- Feature slug: `error-only-defer`
- Support: built in
- Reference: https://ziglang.org/documentation/master/index.html

Schedule cleanup only when returning an error.

## Error values

- Feature slug: `error-values`
- Support: built in

Propagate failures through ordinary formula values.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.
