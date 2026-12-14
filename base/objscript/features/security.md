# ObjScript Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Gas and fuel metering

- Feature slug: `gas-and-fuel-metering`
- Support: built in

Bound compute steps deterministically by charging execution units per instruction.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in

Restrict authority strictly to unforgeable references explicitly passed to a component.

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
