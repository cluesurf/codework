# Glob patterns Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.
