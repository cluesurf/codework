# F* Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Information flow security labels

- Feature slug: `information-flow-security-labels`
- Support: built in

Track confidentiality and integrity lattices statically across variable assignments.

## Verified bounded execution

- Feature slug: `verified-bounded-execution`
- Support: built in

Prove statically before loading that every execution path terminates safely in memory bounds.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Constant time secret types

- Feature slug: `constant-time-secret-types`
- Support: library

Prevent timing side channels by forbidding secret-dependent branches and memory indexing.

## Explicit memory zeroization

- Feature slug: `explicit-memory-zeroization`
- Support: library

Guarantee sensitive secret buffers are scrubbed from RAM without dead-store elimination.
