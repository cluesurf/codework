# TypeScript Syntax

Source grammar delimiters identifiers operators and notation.

## Automatic semicolon insertion

- Feature slug: `automatic-semicolon-insertion`
- Support: built in

Infer statement boundaries from tokens and line breaks.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://www.typescriptlang.org/docs/

Curly-brace delimited blocks with optional semicolons.

```typescript
function isValidPort(port: number): boolean {
  if (port >= 1 && port <= 65535) {
    return true
  }
  return false
}
```
