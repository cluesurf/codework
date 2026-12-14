# Protocol Buffers (.proto)

Protocol Buffers (proto3) is a strongly typed binary serialization and RPC interface definition language built around numbered field tags and varint wire encoding. Numbered tags allow fields to be added or deprecated over time without breaking binary compatibility between older and newer readers.

## Implementation notes

- `01-record-model` defines `MachineMetadata`, `ResultStatus`, and `BenchmarkResult` (using `uint64` microsecond counters, `repeated uint64`, and proto3 `optional string error_message` for explicit field presence) in `code.proto`, with test fixture envelopes importing it in `test.proto`.
- `02-roundtrip-contract` defines `BenchmarkValidator` RPC methods (`ValidateResult` and `RoundtripResult`) plus structured `ValidationIssue` types in `code.proto`, paired with conformance test-vector message contracts in `test.proto`.

## Trade-offs

- Compact wire encodings and disciplined schema evolution come with mandatory code generation, non-human-readable wire payloads, and default-zero semantics for scalar fields without explicit `optional` presence.
