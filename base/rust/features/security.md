# Rust Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Explicit memory zeroization

- Feature slug: `explicit-memory-zeroization`
- Support: library

Guarantee sensitive secret buffers are scrubbed from RAM without dead-store elimination.
