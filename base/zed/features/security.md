# Zed Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Constant time secret types

- Feature slug: `constant-time-secret-types`
- Support: built in

Prevent timing side channels by forbidding secret-dependent branches and memory indexing.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Taint tracking

- Feature slug: `taint-tracking`
- Support: built in

Mark untrusted external inputs and block their flow into sensitive sinks until sanitized.
