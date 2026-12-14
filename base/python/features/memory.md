# Python Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Cycle detecting reference counting

- Feature slug: `cycle-detecting-reference-counting`
- Support: built in

Combine deterministic reference counting with automatic cycle reclamation.

## Resource scopes

- Feature slug: `resource-scopes`
- Support: built in

Tie acquisition and release to a lexical construct.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://docs.python.org/3/

Reference counting plus cycle-detecting garbage collector.

```python
cache: dict[str, int] = {"http": 80, "https": 443}
# Objects reclaim when reference count reaches zero
```
