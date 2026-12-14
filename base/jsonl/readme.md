# JSON Lines (JSONL/NDJSON)

JSON Lines stores a sequence of independent UTF-8 JSON values separated by newline characters (`\n`). Each line is a complete valid JSON document, allowing append-only logging, constant-memory streaming, and parallel line splitting without loading an enclosing array.

## Implementation notes

- `01-record-model` encodes three canonical `BenchmarkResult` records (passing, runtime error, and build error) one per line in `code.jsonl`, paired with per-record verification assertions in `test.jsonl`.
- `02-roundtrip-contract` defines stream framing and record rules in `code.jsonl` and valid plus malformed line-level test vectors in `test.jsonl`.

## Trade-offs

- Streaming and Unix line-oriented processing work directly on gigabyte logs, while pretty-printed multiline records are forbidden and schema metadata must travel out of band or as a dedicated header record.
