# FlatBuffers

FlatBuffers is a zero-copy binary serialization schema language (`flatc`) designed for direct, allocation-free field reads through vtable offsets in little-endian buffers.

## Implementation notes

- `01-record-model` defines `ResultStatus`, `MachineMetadata`, and `BenchmarkResult` in `code.fbs` using `ulong` microsecond fields, `[ulong]` sample vectors, and a nullable `error_message: string` field, verified by an extension test envelope in `test.fbs`.
- `02-roundtrip-contract` declares a `RoundtripEnvelope` union (`AcceptedResult` or `RejectedResult`), structured `ValidationIssue` tables, and a `BenchmarkContract` RPC service in `code.fbs`, paired with conformance suite schemas in `test.fbs`.

## Trade-offs

- Random-access reads without parsing or heap allocation fit latency-sensitive engines and embedded targets, while bottom-up buffer construction requires callers to build child vectors and tables before parent tables.
