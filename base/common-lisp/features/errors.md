# Common Lisp Errors

Failure representation propagation cleanup and recovery protocols.

## Exception handling expressions

- Feature slug: `exception-handling-expressions`
- Support: built in

Compute a value from either a protected expression or an exception handler.

## Nonunwinding condition handlers

- Feature slug: `nonunwinding-condition-handlers`
- Support: built in

Inspect a signaled condition while recovery points remain active.

## Rescue and retry

- Feature slug: `rescue-and-retry`
- Support: built in
- Reference: https://www.eiffel.org/doc/eiffel/Eiffel_programming_language_reserved_words

Execute recovery code then restart the failed routine body.

## Restarts

- Feature slug: `restarts`
- Support: built in
- Reference: https://www.lispworks.com/documentation/HyperSpec/Body/09_adb.htm

Advertise named recovery actions separately from condition handlers.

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
- Support: workaround

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: unsupported

Track recoverable failure types explicitly across function call boundaries.
