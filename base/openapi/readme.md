# OpenAPI

OpenAPI (3.1.0) is a machine-readable specification format for HTTP APIs built directly on JSON Schema Draft 2020-12. It describes paths, HTTP operations, request and response bodies, status codes, reusable schema components, and authentication schemes in YAML or JSON.

## Implementation notes

- `01-record-model` defines `MachineMetadata`, `ResultStatus`, and `BenchmarkResult` (with JSON Schema 2020-12 nullable `["string", "null"]` for `error_message` and `minimum: 0` integer timings) in `code.yaml`, paired with concrete passing and error response examples in `test.yaml`.
- `02-roundtrip-contract` declares `POST /v1/results/roundtrip` and `POST /v1/results/validate` returning `200` on accepted canonical records and `422` with structured `ValidationIssue` arrays on invalid payloads in `code.yaml`, paired with valid and invalid request/response test vectors in `test.yaml`.

## Trade-offs

- Broad code generation, documentation, and schema validation ecosystems work out of the box, while large multi-endpoint specifications become verbose in YAML without `$ref` modularization.
