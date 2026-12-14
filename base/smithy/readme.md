# Smithy

Smithy 2.0 is a protocol-agnostic interface definition language that separates semantic service and shape models from transport protocols through composable traits (`@http`, `@required`, `@range`, `@error`).

## Implementation notes

- `01-record-model` models `ResultStatus`, `MachineMetadata`, `NonNegativeLong`, and `BenchmarkResult` in `code.smithy`, paired with a test service and `@examples` trait assertions in `test.smithy`.
- `02-roundtrip-contract` defines a `BenchmarkContract` service with `RoundtripResult` and `ValidateResult` operations plus a `@error("client")` `ValidationException` structure in `code.smithy`, paired with valid and error `@examples` conformance vectors in `test.smithy`.

## Trade-offs

- Trait composition keeps multi-protocol SDK models concise and reusable compared to raw OpenAPI YAML, while ecosystem adoption outside AWS-oriented tooling remains smaller than OpenAPI or Protobuf.
