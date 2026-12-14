# Go Errors

Failure representation propagation cleanup and recovery protocols.

## Error stack trace capture

- Feature slug: `error-stack-trace-capture`
- Support: built in

Record lightweight error return traces along propagation paths without unwinding overhead.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Panic recovery

- Feature slug: `panic-recovery`
- Support: built in

Intercept an unwinding panic from deferred code.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://go.dev/doc/

Explicit (T, error) multiple returns checked inline.

```go
func ParsePort(raw string) (uint16, error) {
	n, err := strconv.ParseUint(raw, 10, 16)
	if err != nil {
		return 0, err
	}
	if n == 0 {
		return 0, errors.New("port out of range")
	}
	return uint16(n), nil
}
```

Tradeoff: Adds repetitive if err != nil boilerplate and allows callers to forget checking err unless linted.
