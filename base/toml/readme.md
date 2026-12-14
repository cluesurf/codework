# TOML

TOML (v1.0.0) is a minimal configuration format built around explicit `[table]` headers, typed scalars (strings, 64-bit signed integers, floats, booleans, and RFC 3339 timestamps), and homogeneous or mixed arrays. It avoids indentation sensitivity and implicit string coercion.

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` in `code.toml` and companion verification checks plus a failing record in `test.toml`.
- Because TOML intentionally omits a `null` literal, absent optional values such as `error_message` on passing runs are represented by omitting the key rather than writing a sentinel string.
- `02-roundtrip-contract` defines field types and constraints using TOML tables in `code.toml` and valid plus invalid conformance test cases in `test.toml`.

## Trade-offs

- Flat and one-level nested configuration stays clear and unambiguous, while deeply nested arrays of tables become verbose and optional null fields require key omission conventions.
