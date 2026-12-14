# TypeScript Types

Static and dynamic typing inference narrowing and type computation.

## Conditional types

- Feature slug: `conditional-types`
- Support: built in

Compute a type by testing assignability.

## Distributive conditional types

- Feature slug: `distributive-conditional-types`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/handbook/2/conditional-types.html

Apply a conditional type separately to union members.

## Key remapping

- Feature slug: `key-remapping`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/handbook/2/mapped-types

Transform or filter keys inside a mapped type.

## Mapped tuple preservation

- Feature slug: `mapped-tuple-preservation`
- Support: built in

Transform tuple element types while keeping tuple shape.

## Mapped types

- Feature slug: `mapped-types`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/handbook/2/mapped-types

Iterate over property keys to build another type.

## Template literal types

- Feature slug: `template-literal-types`
- Support: built in

Construct string types by interpolating other types.

## Variadic type tuples

- Feature slug: `variadic-type-tuples`
- Support: built in

Represent a variable sequence of types in tuple positions.

## Bottom type

- Feature slug: `bottom-type`
- Support: built in

Classify expressions that never produce a normal value.

## Branded nominal types

- Feature slug: `branded-nominal-types`
- Support: built in

Distinguish structurally identical primitives through zero-cost nominal tags.

## Exact closed record types

- Feature slug: `exact-closed-record-types`
- Support: built in

Reject unexpected extra fields when matching structural record types.

## Flow narrowing

- Feature slug: `flow-narrowing`
- Support: built in

Refine known types along branches of control flow.

## Indexed access types

- Feature slug: `indexed-access-types`
- Support: built in

Compute the type of a property selected by a key type.

## Intersection types

- Feature slug: `intersection-types`
- Support: built in

Require several type constraints simultaneously.

## Literal types

- Feature slug: `literal-types`
- Support: built in

Use a particular literal as a type.

## Null coalescing

- Feature slug: `null-coalescing`
- Support: built in

Provide a fallback specifically for absence.

## Null safety

- Feature slug: `null-safety`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

strictNullChecks separates null and undefined in types.

```typescript
type PatchField<T> =
  | { form: 'keep' }
  | { form: 'clear' }
  | { form: 'set'; value: T }

type UserPatch = {
  nickname: PatchField<string>
}
```

Tradeoff: Requires enabling exactOptionalPropertyTypes in tsconfig because default mode blurs missing and undefined.

## Optional chaining

- Feature slug: `optional-chaining`
- Support: built in

Skip a member access when its receiver is absent.

## Recursive types

- Feature slug: `recursive-types`
- Support: built in

Refer to a type inside its own definition.

## Static typing

- Feature slug: `static-typing`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

Structural type checking erased before runtime.

```typescript
interface Endpoint {
  host: string
  port: number
}

function formatUrl(target: Endpoint): string {
  return `https://${target.host}:${target.port}`
}
```

Tradeoff: Types are erased at runtime unless paired with a schema validator at external I/O boundaries.

## Structural compatibility

- Feature slug: `structural-compatibility`
- Support: built in

Compare available members to decide compatibility.

## Top type

- Feature slug: `top-type`
- Support: built in

Provide a common supertype for all values in a domain.

## Type aliases

- Feature slug: `type-aliases`
- Support: built in

Give another name to an existing type.

## Type erasure

- Feature slug: `type-erasure`
- Support: built in

Remove selected static type information during translation.

## Type inference

- Feature slug: `type-inference`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

Control-flow narrowing and contextual return inference.

```typescript
const ports = [80, 443, 8080]
const secure = ports.filter(port => port === 443)

function normalize(input: string | number) {
  return typeof input === "string" ? input.trim() : String(input)
}
```

## Type predicates

- Feature slug: `type-predicates`
- Support: built in

Let a user defined test narrow a value in callers.

## Union types

- Feature slug: `union-types`
- Support: built in

Accept values from any listed alternative.
