# Rul Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Hardware capability bounds

- Feature slug: `hardware-capability-bounds`
- Support: built in

Enforce pointer bounds and permissions directly in hardware-tagged fat capabilities.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in

Gate file network environment and subprocess access through runtime capability flags.
