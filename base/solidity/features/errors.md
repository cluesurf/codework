# Solidity Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: unsupported

Run cleanup on normal and exceptional exits.

## Result types

- Feature slug: `result-types`
- Support: unsupported

Represent success and failure as tagged alternatives.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: unsupported

Track recoverable failure types explicitly across function call boundaries.
