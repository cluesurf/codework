# Compact Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Information flow security labels

- Feature slug: `information-flow-security-labels`
- Support: built in

Track confidentiality and integrity lattices statically across variable assignments.

## Taint tracking

- Feature slug: `taint-tracking`
- Support: built in

Mark untrusted external inputs and block their flow into sensitive sinks until sanitized.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.
