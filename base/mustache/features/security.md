# Mustache Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Contextual template escaping

- Feature slug: `contextual-template-escaping`
- Support: built in

Automatically escape interpolated template content according to output context.

## Zero ambient I/O purity

- Feature slug: `zero-ambient-i-o-purity`
- Support: built in

Forbid hidden filesystem network or clock access anywhere outside explicit host boundaries.

## Permission sandboxing

- Feature slug: `permission-sandboxing`
- Support: built in

Gate file network environment and subprocess access through runtime capability flags.
