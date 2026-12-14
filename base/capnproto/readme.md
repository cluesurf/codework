# Cap'n Proto

Cap'n Proto is a zero-copy binary serialization and capability-based RPC schema language. Its wire format matches the aligned in-memory struct layout directly so readers traverse messages from mapped buffers without a parsing or unpacking pass.

## Implementation notes

- `01-record-model` defines `MachineMetadata`, `ResultStatus`, and `BenchmarkResult` in `code.capnp` using sequential field ordinals (`@0..@13`) and an explicit tagged `union` for optional `errorMessage`. `test.capnp` imports `code.capnp` and declares constant verification fixtures.
- `02-roundtrip-contract` declares a capability `BenchmarkContract` interface (`validate` and `roundtrip`) with structured `ValidationIssue` records in `code.capnp` and conformance vector definitions in `test.capnp`.

## Trade-offs

- Zero-copy traversal eliminates decode latency and allocations, while word-aligned pointer layouts introduce zero padding on uncompressed wires unless packed encoding is enabled.
