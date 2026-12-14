# Python Data

Composite structures algebraic sums memory layouts and properties.

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Data classes and derived records

- Feature slug: `data-classes-and-derived-records`
- Support: library

Automatically synthesize equality hashing copying and formatting for value records.

## Enums

- Feature slug: `enums`
- Support: library

Declare named alternatives.

## Named tuples

- Feature slug: `named-tuples`
- Support: library

Provide field names alongside positional structure.

## Weak references

- Feature slug: `weak-references`
- Support: library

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
