# Rust Security

Capabilities sandboxing taint tracking constant-time code and metering.

## Explicit memory zeroization

- Feature slug: `explicit-memory-zeroization`
- Support: built in

Guarantee sensitive secret buffers are scrubbed from RAM without dead-store elimination.
