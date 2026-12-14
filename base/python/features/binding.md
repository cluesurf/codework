# Python Binding

Variable scoping assignment destructuring and lexical visibility.

## Assignment expressions

- Feature slug: `assignment-expressions`
- Support: built in

Bind a result within a larger expression.

## Blank discard identifier

- Feature slug: `blank-discard-identifier`
- Support: built in

Ignore an unused value or binding explicitly with a dedicated placeholder name.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Nonlocal rebinding

- Feature slug: `nonlocal-rebinding`
- Support: built in

Explicitly update an enclosing function binding.

## Parallel assignment

- Feature slug: `parallel-assignment`
- Support: built in

Evaluate right sides before writing multiple destinations.

## Rest binding

- Feature slug: `rest-binding`
- Support: built in

Collect unmatched elements in one binding.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: unsupported
- Reference: https://docs.python.org/3/

Names and most collections are mutable unless frozen dataclasses or tuples are used.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Endpoint:
    host: str
    port: int
```
