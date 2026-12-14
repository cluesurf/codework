# Modula-9 Errors

Failure representation propagation cleanup and recovery protocols.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: built in

Require selected exceptions to be declared or handled.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in

Track recoverable failure types explicitly across function call boundaries.

## Typed throws

- Feature slug: `typed-throws`
- Support: built in

Restrict the type of thrown errors in a signature.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: unsupported

Assign stable documented identifiers to compiler and runtime diagnostics.
