# Rust Errors

Failure representation propagation cleanup and recovery protocols.

## Error stack trace capture

- Feature slug: `error-stack-trace-capture`
- Support: built in

Record lightweight error return traces along propagation paths without unwinding overhead.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Propagation operator

- Feature slug: `propagation-operator`
- Support: built in

Unwrap success or return a failure early.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://doc.rust-lang.org/book/

Result<T, E> with postfix ? early return.

```rust
enum PortError {
    Invalid(std::num::ParseIntError),
    OutOfRange,
}

fn parse_port(raw: &str) -> Result<u16, PortError> {
    let port: u16 = raw.parse().map_err(PortError::Invalid)?;
    if port == 0 {
        return Err(PortError::OutOfRange);
    }
    Ok(port)
}
```

Tradeoff: Requires designing error enums or adopting helper crates when combining heterogeneous error types.

## Unreachable expressions

- Feature slug: `unreachable-expressions`
- Support: built in

Mark a control path as impossible.

## Panic recovery

- Feature slug: `panic-recovery`
- Support: library

Intercept an unwinding panic from deferred code.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: unsupported

Run cleanup on normal and exceptional exits.
