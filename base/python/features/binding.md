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

## Compound assignment

- Feature slug: `compound-assignment`
- Support: built in

Combine an operation and assignment with a single evaluation of the target location.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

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

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Variable assignment

- Feature slug: `variable-assignment`
- Support: built in

Replace the current value of a mutable binding.

## Block scope

- Feature slug: `block-scope`
- Support: unsupported

Limit a binding to a syntactic block.

## Constant declarations

- Feature slug: `constant-declarations`
- Support: unsupported

Associate a name with a compile time constant.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: unsupported

Forbid reassignment of a bound name.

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
