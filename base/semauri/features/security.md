# Semauri Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in

Gate file network environment and subprocess access through runtime capability flags.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: workaround

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.
