# JSON

JSON (RFC 8259) is a text data interchange format built on six value types: objects, arrays, strings, numbers, booleans, and null. It uses strict double-quoted keys, permits no comments or trailing commas, and parses identically across virtually every programming language runtime.

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` payload in `code.json` and pairs it with structural assertions and error-status fixture records in `test.json`.
- `02-roundtrip-contract` defines a JSON Schema Draft 2020-12 contract in `code.json` and valid plus invalid conformance test vectors in `test.json`.
- Integer microsecond counters use plain JSON integers rather than formatted strings so downstream validators preserve numeric bounds.

## Trade-offs

- Universal parser availability and unambiguous grammar come at the cost of no native comments, no trailing commas, no binary byte arrays, and no distinction between 64-bit integers and IEEE-754 doubles at the syntax layer.
