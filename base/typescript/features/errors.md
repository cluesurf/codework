# TypeScript Errors

Failure representation propagation cleanup and recovery protocols.

## Exception chaining

- Feature slug: `exception-chaining`
- Support: built in

Retain the triggering exception on a new failure.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: built in

Run cleanup on normal and exceptional exits.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Assertions

- Feature slug: `assertions`
- Support: library

Check a condition at a program point.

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

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Result types

- Feature slug: `result-types`
- Support: unsupported

Represent success and failure as tagged alternatives.
