# CleverLang Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Constant time secret types

- Feature slug: `constant-time-secret-types`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Prevent timing side channels by forbidding secret-dependent branches and memory indexing.

## Information flow security labels

- Feature slug: `information-flow-security-labels`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Track confidentiality and integrity lattices statically across variable assignments.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in
- Reference: https://github.com/cleverlang/cleverlang#readme

Gate file network environment and subprocess access through runtime capability flags.
