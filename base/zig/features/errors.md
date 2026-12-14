# Zig Errors

Failure representation propagation cleanup and recovery protocols.

## Error stack trace capture

- Feature slug: `error-stack-trace-capture`
- Support: built in

Record lightweight error return traces along propagation paths without unwinding overhead.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Error only defer

- Feature slug: `error-only-defer`
- Support: built in
- Reference: https://ziglang.org/documentation/master/index.html

Schedule cleanup only when returning an error.

## Error unions

- Feature slug: `error-unions`
- Support: built in

Pair a payload type with a set of possible errors.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Propagation operator

- Feature slug: `propagation-operator`
- Support: built in

Unwrap success or return a failure early.

## Structured error codes

- Feature slug: `structured-error-codes`
- Support: built in

Assign stable documented identifiers to compiler and runtime diagnostics.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://ziglang.org/documentation/master/

Error unions (!T) with prefix try and errdefer.

```rust
const std = @import("std");

fn parsePort(raw: []const u8) !u16 {
    const port = try std.fmt.parseInt(u16, raw, 10);
    if (port == 0) return error.OutOfRange;
    return port;
}
```

Tradeoff: Error payloads cannot carry rich structured fields directly inside the error union without an out-parameter.

## Unreachable expressions

- Feature slug: `unreachable-expressions`
- Support: built in

Mark a control path as impossible.

## Assertions

- Feature slug: `assertions`
- Support: library

Check a condition at a program point.

## Exceptions

- Feature slug: `exceptions`
- Support: unsupported

Transfer a failure to a dynamically enclosing handler.
