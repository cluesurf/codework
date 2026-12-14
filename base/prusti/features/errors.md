# Prusti Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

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

## Unreachable expressions

- Feature slug: `unreachable-expressions`
- Support: built in

Mark a control path as impossible.
