# WebAssembly Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Gas and fuel metering

- Feature slug: `gas-and-fuel-metering`
- Support: built in

Bound compute steps deterministically by charging execution units per instruction.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in

Gate file network environment and subprocess access through runtime capability flags.

## Validated structured control flow

- Feature slug: `validated-structured-control-flow`
- Support: built in

Restrict jumps and loops to verifiable structured trees preventing driver hangs or UB.
