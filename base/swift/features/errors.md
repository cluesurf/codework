# Swift Errors

Failure representation propagation cleanup and recovery protocols.

## Checked contract failure trapping

- Feature slug: `checked-contract-failure-trapping`
- Support: built in

Convert violated preconditions or bounds checks into deterministic traps instead of UB.

## Deferred statements

- Feature slug: `deferred-statements`
- Support: built in

Schedule cleanup for scope or function exit.

## Must use return checks

- Feature slug: `must-use-return-checks`
- Support: built in

Warn or fail when a caller silently ignores a returned error or critical value.

## Optional try

- Feature slug: `optional-try`
- Support: built in

Convert a thrown failure to absence.

## Result types

- Feature slug: `result-types`
- Support: built in

Represent success and failure as tagged alternatives.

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
