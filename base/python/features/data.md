# Python Data

Composite structures algebraic sums memory layouts and properties.

## Data classes and derived records

- Feature slug: `data-classes-and-derived-records`
- Support: built in

Automatically synthesize equality hashing copying and formatting for value records.

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Weak references

- Feature slug: `weak-references`
- Support: built in

Refer to an object without keeping it alive.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: workaround
- Reference: https://docs.python.org/3/

Union types of dataclasses matched with match/case.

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
