# CodeQL Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Taint tracking

- Feature slug: `taint-tracking`
- Support: library

Mark untrusted external inputs and block their flow into sensitive sinks until sanitized.
