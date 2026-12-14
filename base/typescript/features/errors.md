# TypeScript Errors

Failure representation propagation cleanup and recovery protocols.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: workaround
- Reference: https://www.typescriptlang.org/docs/

Untyped throw and catch built in with typed Result unions by convention.

```typescript
type PortResult =
  | { ok: true; value: number }
  | { ok: false; reason: 'invalid_number' | 'out_of_range' }

function parsePort(raw: string): PortResult {
  const port = Number(raw)
  if (!Number.isInteger(port)) return { ok: false, reason: 'invalid_number' }
  if (port < 1 || port > 65535) return { ok: false, reason: 'out_of_range' }
  return { ok: true, value: port }
}
```
