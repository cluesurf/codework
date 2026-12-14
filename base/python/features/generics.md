# Python Generics

Parametric polymorphism constraints variance and type classes.

## Generic type parameters

- Feature slug: `generic-types`
- Support: built in
- Reference: https://docs.python.org/3/

Inline [K, V] type parameter syntax (PEP 695).

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class CacheEntry[K, V]:
    key: K
    value: V
    expires_at: int
```
