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

## Object literals

- Feature slug: `object-literals`
- Support: built in

Construct an object by listing properties inline.
