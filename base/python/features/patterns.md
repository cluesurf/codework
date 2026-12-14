# Python Patterns

Structural matching guards exhaustiveness and custom recognizers.

## Literal patterns

- Feature slug: `literal-patterns`
- Support: built in

Select a branch by a constant value.

## Mapping patterns

- Feature slug: `mapping-patterns`
- Support: built in

Match values under selected keys.

## Or patterns

- Feature slug: `or-patterns`
- Support: built in

Share a branch across alternative patterns.

## Pattern guards

- Feature slug: `pattern-guards`
- Support: built in

Add a boolean condition after structural matching.

## Pattern matching

- Feature slug: `pattern-matching`
- Support: built in
- Reference: https://docs.python.org/3/

Structural match/case statements over sequences, mappings, and classes.

```python
def parse_port(raw: str) -> int:
    port = int(raw)
    if not (1 <= port <= 65535):
        raise ValueError("port out of range")
    return port
```

## Sequence patterns

- Feature slug: `sequence-patterns`
- Support: built in

Match ordered components with optional variable length parts.

## Wildcard patterns

- Feature slug: `wildcard-patterns`
- Support: built in

Accept any input and discard it.
