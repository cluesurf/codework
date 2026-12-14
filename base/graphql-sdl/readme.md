# GraphQL SDL

GraphQL Schema Definition Language declares strongly typed object graphs, enums, input types, unions, interfaces, and explicit non-null modifiers (`!`) over a single introspectable API endpoint.

## Implementation notes

- `01-record-model` defines a custom `UInt64` scalar for 64-bit integer microsecond timings, `ResultStatus`, `MachineMetadata`, and `BenchmarkResult` (with nullable `errorMessage: String`) in `code.graphql`, paired with verification queries and fixture assertions in `test.graphql`.
- `02-roundtrip-contract` declares `BenchmarkResultInput`, `ValidationErrorCode`, and the `RoundtripOutcome` union (`AcceptedBenchmarkResult | RejectedBenchmarkResult`) on `validateBenchmarkResult` and `roundtripBenchmarkResult` mutations in `code.graphql`, paired with executable validation query documents in `test.graphql`.

## Trade-offs

- Exact field selection and built-in schema introspection reduce client over-fetching, while built-in `Int` is limited to signed 32-bit values (requiring a custom scalar for 64-bit microsecond timings) and HTTP response caching requires extra coordination.
