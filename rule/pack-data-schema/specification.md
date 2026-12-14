# Data, Schema, and Interface Definition Domain Pack

Applies to serialization formats, schemas, and IDLs (`json`, `json5`, `jsonc`, `jsonl`, `toml`, `yaml`, `xml`, `csv`, `messagepack`, `protobuf`, `thrift`, `avro`, `capnproto`, `flatbuffers`, `asn1`, `openapi`, `asyncapi`, `smithy`, `wit`, `graphql-sdl`).

## Tasks
- `01-record-model`: Define or encode the canonical `BenchmarkResult` structure (machine metadata, status enum, integer microsecond timings, sample array, optional error message).
- `02-roundtrip-contract`: Define a schema/service contract or roundtrip test vector verifying valid and invalid payload handling.
