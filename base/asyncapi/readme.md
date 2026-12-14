# AsyncAPI

AsyncAPI (3.0.0) is a protocol-agnostic specification for event-driven and message-broker APIs such as Kafka, AMQP, MQTT, and WebSockets. It separates channels, send/receive operations, reusable message definitions, and payload schemas.

## Implementation notes

- `01-record-model` declares a `benchmarkResultRecorded` channel and message carrying the canonical `BenchmarkResult` schema in `code.yaml`, with passing and error message payload examples in `test.yaml`.
- `02-roundtrip-contract` defines three channels (`benchmark/submit`, `benchmark/accepted`, and `benchmark/rejected`) with explicit `send` and `receive` operations and `ValidationIssue` rejection envelopes in `code.yaml`, paired with valid and invalid event vectors in `test.yaml`.

## Trade-offs

- Standardizing event topics, headers, and schemas across brokers improves observability and code generation, while broker-specific delivery guarantees still require protocol bindings outside the base contract.
