# Fid Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Constant time secret types

- Feature slug: `constant-time-secret-types`
- Support: built in
- Reference: https://fid-lang.org/docs

Prevent timing side channels by forbidding secret-dependent branches and memory indexing.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in
- Reference: https://fid-lang.org/docs

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in
- Reference: https://fid-lang.org/docs

Gate file network environment and subprocess access through runtime capability flags.
