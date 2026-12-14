# Python Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Exception chaining

- Feature slug: `exception-chaining`
- Support: built in

Retain the triggering exception on a new failure.

## Exception groups

- Feature slug: `exception-groups`
- Support: built in

Handle matching subsets of a collection of failures.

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
- Reference: https://docs.python.org/3/

Unchecked runtime exceptions via raise/try/except.

```python
def parse_port(raw: str) -> int:
    port = int(raw)
    if not (1 <= port <= 65535):
        raise ValueError("port out of range")
    return port
```
