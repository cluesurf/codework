# Halis Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Taint tracking

- Feature slug: `taint-tracking`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Mark untrusted external inputs and block their flow into sensitive sinks until sanitized.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in
- Reference: https://github.com/mhieuhonda/halis-lang#readme

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.
