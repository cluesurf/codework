# TypeScript Data

Composite structures algebraic sums memory layouts and properties.

## Algebraic sum types

- Feature slug: `sum-types`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

Discriminated unions over plain objects.

```typescript
type PatchField<T> =
  | { form: 'keep' }
  | { form: 'clear' }
  | { form: 'set'; value: T }

type UserPatch = {
  nickname: PatchField<string>
}
```

## Anonymous records

- Feature slug: `anonymous-records`
- Support: built in

Construct a structural record without declaring a named type.

## Enums

- Feature slug: `enums`
- Support: built in

Declare named alternatives.

## Named tuples

- Feature slug: `named-tuples`
- Support: built in

Provide field names alongside positional structure.

## Object literals

- Feature slug: `object-literals`
- Support: built in

Construct an object by listing properties inline.

## Record punning

- Feature slug: `record-punning`
- Support: built in

Infer field bindings from matching names.

## Tuples

- Feature slug: `tuples`
- Support: built in

Group positional values of potentially different types.

## Weak references

- Feature slug: `weak-references`
- Support: built in

Refer to an object without keeping it alive.
