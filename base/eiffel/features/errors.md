# Eiffel Errors

Failure representation propagation cleanup and recovery protocols.

## Rescue and retry

- Feature slug: `rescue-and-retry`
- Support: built in
- Reference: https://www.eiffel.org/doc/eiffel/Eiffel_programming_language_reserved_words

Execute recovery code then restart the failed routine body.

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
