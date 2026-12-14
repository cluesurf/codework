# Term Data

Composite structures algebraic sums memory layouts and properties.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://term.surf/guides

Tagged case variants with exhaustive sift matching.

```tree
form patch-field
  head t
  case keep
  case clear
  case set
    link value, like t

form user-patch
  link nickname, like patch-field, like text
```

## Default field values

- Feature slug: `default-field-values`
- Support: built in

Supply automatic initial values for omitted fields in struct or record literals.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

## Records

- Feature slug: `records`
- Support: built in

Group named fields in one value.

## Structural equality

- Feature slug: `structural-equality`
- Support: built in

Compare values by recursively comparing components.

## Tagged unions

- Feature slug: `tagged-unions`
- Support: built in

Associate alternative specific payloads with tags.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.
