# hd-lang Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Object capability security

- Feature slug: `object-capability-security`
- Support: built in
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Restrict authority strictly to unforgeable references explicitly passed to a component.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in
- Reference: https://github.com/HerringtonDarkholme/hd-lang#readme

Gate file network environment and subprocess access through runtime capability flags.
