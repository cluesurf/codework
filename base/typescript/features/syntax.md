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

## Line comments

- Feature slug: `line-comments`
- Support: built in

Ignore text through the end of a line.

## Optional semicolons

- Feature slug: `optional-semicolons`
- Support: built in

Allow statement terminators to be omitted at line boundaries.

## Trailing commas

- Feature slug: `trailing-commas`
- Support: built in

Permit a final comma after the last item in lists parameters and records.

## Unicode identifiers

- Feature slug: `unicode-identifiers`
- Support: built in

Allow letters outside ASCII in names.

## Keyword delimited blocks

- Feature slug: `keyword-delimited-blocks`
- Support: unsupported

Close compound blocks with explicit end keywords instead of braces or indentation.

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
