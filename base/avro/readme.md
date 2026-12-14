# Avro Schema

Apache Avro is a compact binary serialization format that omits field tags and names from wire payloads, relying instead on JSON-encoded schemas (`.avsc`) paired with explicit writer-to-reader schema resolution rules.

## Implementation notes

- `01-record-model` defines the `BenchmarkResult` record in `code.avsc` with nested `MachineMetadata`, a `ResultStatus` enum, `long` microsecond timings, an array of `long` samples, and union `["null", "string"]` with `"default": null` for `error_message`. `test.avsc` defines a compatible reader schema verifying schema evolution defaults.
- `02-roundtrip-contract` defines a typed `RoundtripEnvelope` contract with structured `ValidationIssue` unions in `code.avsc` and a `RoundtripTestVector` schema in `test.avsc`.

## Trade-offs

- Untagged binary encoding yields minimal payload size for high-volume streams like Kafka and Parquet pipelines, but every reader requires the exact writer schema via an embedded container header or schema registry.
