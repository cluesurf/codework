# Python Syntax

Source grammar delimiters identifiers operators and notation.

## Chained comparisons

- Feature slug: `chained-comparisons`
- Support: built in

Compare adjacent operands with shared middle expressions.

## Contextual keywords

- Feature slug: `contextual-keywords`
- Support: built in

Reserve a word only in specific syntactic positions.

## Documentation comments

- Feature slug: `documentation-comments`
- Support: built in

Associate structured documentation with a declaration.

## Empty statements

- Feature slug: `empty-statements`
- Support: built in

Explicitly perform no action where a statement is required.

## Explicit line continuation

- Feature slug: `explicit-line-continuation`
- Support: built in

Escape a newline to keep reading the statement.

## Identifier normalization

- Feature slug: `identifier-normalization`
- Support: built in

Canonicalize Unicode spellings before lookup.

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: built in
- Reference: https://docs.python.org/3/

Indentation defines every compound block after a trailing colon.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class CacheEntry[K, V]:
    key: K
    value: V
    expires_at: int
```

Tradeoff: Multi-line anonymous expressions remain limited compared to brace-delimited languages.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Unicode identifiers

- Feature slug: `unicode-identifiers`
- Support: built in

Allow letters outside ASCII in names.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: unsupported

Group statements and declarations with explicit curly braces.

## Keyword delimited blocks

- Feature slug: `keyword-delimited-blocks`
- Support: unsupported

Close compound blocks with explicit end keywords instead of braces or indentation.
