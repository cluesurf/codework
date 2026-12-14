# Python Types

Static and dynamic typing inference narrowing and type computation.

## Variadic type tuples

- Feature slug: `variadic-type-tuples`
- Support: built in

Represent a variable sequence of types in tuple positions.

## Duck typing

- Feature slug: `duck-typing`
- Support: built in

Attempt an operation without requiring declared conformance.

## Dynamic typing

- Feature slug: `dynamic-typing`
- Support: built in

Determine applicable operations from values during execution.

## Null safety

- Feature slug: `null-safety`
- Support: library
- Reference: https://docs.python.org/3/

T | None checked statically only when running pyright or mypy.

```python
from enum import Enum

class Missing(Enum):
    TOKEN = 0

MISSING = Missing.TOKEN

def update_user(*, nickname: str | None | Missing = MISSING) -> None:
    if nickname is MISSING:
        return
    # None clears the nickname; str updates it
```

## Static typing

- Feature slug: `static-typing`
- Support: library
- Reference: https://docs.python.org/3/

Optional type hints checked by external tools (pyright, mypy).

```python
def format_endpoint(host: str, port: int) -> str:
    return f"https://{host}:{port}"
```

Tradeoff: Annotations are not enforced automatically by CPython at runtime.

## Type inference

- Feature slug: `type-inference`
- Support: library
- Reference: https://docs.python.org/3/

Inferred by external static checkers rather than enforced at runtime.

```python
ports = [80, 443, 8080]
secure = [port for port in ports if port == 443]
```

## Gradual typing

- Feature slug: `gradual-typing`
- Support: workaround

Mix annotated and dynamically checked regions.
