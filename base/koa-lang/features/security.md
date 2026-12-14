# Koa Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Gas and fuel metering

- Feature slug: `gas-and-fuel-metering`
- Support: built in

Bound compute steps deterministically by charging execution units per instruction.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.

## Validated structured control flow

- Feature slug: `validated-structured-control-flow`
- Support: built in

Restrict jumps and loops to verifiable structured trees preventing driver hangs or UB.
