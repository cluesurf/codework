# Staal Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Information flow security labels

- Feature slug: `information-flow-security-labels`
- Support: built in

Track confidentiality and integrity lattices statically across variable assignments.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Taint tracking

- Feature slug: `taint-tracking`
- Support: built in

Mark untrusted external inputs and block their flow into sensitive sinks until sanitized.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Explicit memory zeroization

- Feature slug: `explicit-memory-zeroization`
- Support: built in

Guarantee sensitive secret buffers are scrubbed from RAM without dead-store elimination.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in

Gate file network environment and subprocess access through runtime capability flags.
