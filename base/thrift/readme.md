# Apache Thrift IDL

Apache Thrift is a cross-language serialization and RPC interface definition language that separates typed service and struct contracts from pluggable wire protocols (binary, compact, and JSON) and transports.

## Implementation notes

- `01-record-model` models `MachineMetadata`, `ResultStatus`, and `BenchmarkResult` with explicit `required` and `optional` fields and 64-bit integer (`i64`) microsecond timings in `code.thrift`, verified through an included fixture harness in `test.thrift`.
- `02-roundtrip-contract` declares a typed `BenchmarkContract` service with a declared `ValidationException` and roundtrip RPCs in `code.thrift`, paired with conformance test structs in `test.thrift`.

## Trade-offs

- Broad multi-language code generation and pluggable transports make Thrift portable across polyglot services, while Thrift lacks unsigned integer primitives (`i64` is signed) and generates heavier client/server stubs than lean wire-only schemas.
