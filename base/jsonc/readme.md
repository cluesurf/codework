# JSONC

JSONC (JSON with Comments) extends RFC 8259 JSON with C-style single-line (`//`) and block (`/* */`) comments, and many editors also allow trailing commas. Unlike JSON5, JSONC keeps strict double-quoted object keys and strings so stripping comments yields plain standard JSON.

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` structure with inline documentation comments in `code.jsonc` and test assertions plus error cases in `test.jsonc`.
- `02-roundtrip-contract` defines a comment-stripping and schema validation contract in `code.jsonc` with valid and invalid test vectors in `test.jsonc`.

## Trade-offs

- Comment stripping provides a low-friction bridge to standard JSON tooling, yet JSONC has no formal IETF standard, so parsers disagree on whether trailing commas are permitted.
