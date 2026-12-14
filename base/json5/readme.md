# JSON5

JSON5 is an extension of JSON defined as a strict subset of ECMAScript 5.1 literal syntax. It adds single-line and block comments, unquoted ECMAScript identifier keys, single-quoted strings, trailing commas, hexadecimal integer literals, and explicit positive numeric signs while mapping onto the same dynamic data model as JSON.

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` payload in `code.json5` using unquoted keys, comments, and trailing commas, paired with structural verification vectors in `test.json5`.
- `02-roundtrip-contract` defines a roundtrip normalization contract in `code.json5` and valid plus malformed test vectors in `test.json5`.

## Trade-offs

- Hand-edited configuration files become cleaner and easier to annotate than RFC 8259 JSON, but files require a dedicated JSON5 parser before passing into strict JSON pipelines.
