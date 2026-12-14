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

## Error values

- Feature slug: `error-values`
- Support: built in

Propagate failures through ordinary formula values.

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

## Exception chaining

- Feature slug: `exception-chaining`
- Support: library

Retain the triggering exception on a new failure.

## Assertions

- Feature slug: `assertions`
- Support: unsupported

Check a condition at a program point.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.

## Propagation operator

- Feature slug: `propagation-operator`
- Support: unsupported

Unwrap success or return a failure early.

## Result types

- Feature slug: `result-types`
- Support: unsupported

Represent success and failure as tagged alternatives.
