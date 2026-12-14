# Ruby Errors

Failure representation propagation cleanup and recovery protocols.

## Rescue and retry

- Feature slug: `rescue-and-retry`
- Support: built in
- Reference: https://www.eiffel.org/doc/eiffel/Eiffel_programming_language_reserved_words

Execute recovery code then restart the failed routine body.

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
