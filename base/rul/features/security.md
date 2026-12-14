# Rul Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Hardware capability bounds

- Feature slug: `hardware-capability-bounds`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Enforce pointer bounds and permissions directly in hardware-tagged fat capabilities.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Prove statically before loading that every execution path terminates safely in memory bounds.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in
- Reference: https://github.com/rul-lang/rul#readme

Gate file network environment and subprocess access through runtime capability flags.
