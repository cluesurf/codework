# GW-BASIC Errors

Failure representation propagation cleanup and recovery protocols.

## Rescue and retry

- Feature slug: `rescue-and-retry`
- Support: built in
- Reference: https://www.eiffel.org/doc/eiffel/Eiffel_programming_language_reserved_words

Execute recovery code then restart the failed routine body.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Result types

- Feature slug: `result-types`
- Support: unsupported

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: unsupported

Track recoverable failure types explicitly across function call boundaries.
