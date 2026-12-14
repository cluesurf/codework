# Go Syntax

Source grammar delimiters identifiers operators and notation.

## Automatic semicolon insertion

- Feature slug: `automatic-semicolon-insertion`
- Support: built in

Infer statement boundaries from tokens and line breaks.

## Brace delimited blocks

- Feature slug: `brace-delimited-blocks`
- Support: built in

Group statements and declarations with explicit curly braces.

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

## Significant indentation

- Feature slug: `significant-indentation`
- Support: unsupported
- Reference: https://go.dev/doc/

Curly-brace delimited blocks with automatic semicolon insertion.

```go
func isValidPort(port int) bool {
	if port >= 1 && port <= 65535 {
		return true
	}
	return false
}
```
