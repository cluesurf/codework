# Swift Errors

Failure representation propagation cleanup and recovery protocols.

## Assertions

- Feature slug: `assertions`
- Support: built in

Check a condition at a program point.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Exceptions

- Feature slug: `exceptions`
- Support: built in

Transfer a failure to a dynamically enclosing handler.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Optional try

- Feature slug: `optional-try`
- Support: built in

Convert a thrown failure to absence.

## Typed error propagation

- Feature slug: `error-propagation`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Explicit try markers and Swift 6 typed throws.

```swift
enum PortError: Error {
    case invalidNumber
    case outOfRange
}

func parsePort(_ raw: String) throws(PortError) -> UInt16 {
    guard let value = UInt16(raw) else { throw .invalidNumber }
    guard value > 0 else { throw .outOfRange }
    return value
}
```

## Typed throws

- Feature slug: `typed-throws`
- Support: built in

Restrict the type of thrown errors in a signature.

## Result types

- Feature slug: `result-types`
- Support: library

Represent success and failure as tagged alternatives.

## Checked exceptions

- Feature slug: `checked-exceptions`
- Support: unsupported

Require selected exceptions to be declared or handled.

## Finally blocks

- Feature slug: `finally-blocks`
- Support: unsupported

Run cleanup on normal and exceptional exits.
