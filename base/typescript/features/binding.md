# TypeScript Binding

Variable scoping assignment destructuring and lexical visibility.

## Block scope

- Feature slug: `block-scope`
- Support: built in

Limit a binding to a syntactic block.

## Destructuring

- Feature slug: `destructuring`
- Support: built in

Bind component names from a structured value.

## Function scope

- Feature slug: `function-scope`
- Support: built in

Share a local binding across blocks of a function.

## Hoisting

- Feature slug: `hoisting`
- Support: built in

Establish declarations before their textual position executes.

## Immutable bindings

- Feature slug: `immutable-bindings`
- Support: built in

Forbid reassignment of a bound name.

## Lexical scope

- Feature slug: `lexical-scope`
- Support: built in

Resolve free names using surrounding source scopes.

## Parameter destructuring

- Feature slug: `parameter-destructuring`
- Support: built in

Unpack records tuples or arrays directly inside function parameter lists.

## Rest binding

- Feature slug: `rest-binding`
- Support: built in

Collect unmatched elements in one binding.

## Scope extrusion by closure

- Feature slug: `scope-extrusion-by-closure`
- Support: built in

Keep captured bindings reachable after their defining call returns.

## Temporal dead zone

- Feature slug: `temporal-dead-zone`
- Support: built in
- Reference: https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Statements/let?retiredLocale=uk

Reject access to a binding before initialization in its scope.

## Immutable bindings by default

- Feature slug: `immutability-default`
- Support: workaround
- Reference: https://www.typescriptlang.org/docs/

const prevents rebinding while object properties need readonly.

```typescript
interface Snapshot {
  readonly version: string
  readonly tags: readonly string[]
}

const config = { retries: 3, timeoutMs: 5000 } as const
```
