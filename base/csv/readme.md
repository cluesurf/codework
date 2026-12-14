# CSV

CSV (Comma-Separated Values, RFC 4180) is a plain-text tabular exchange format representing flat records as comma-delimited rows with double-quote escaping for embedded commas, quotes, or line breaks.

## Implementation notes

- `01-record-model` flattens the canonical `BenchmarkResult` structure (machine fields, status, microsecond timings, serialized sample array, and optional `error_message`) into RFC 4180 rows in `code.csv` and pairs them with column assertions in `test.csv`.
- `02-roundtrip-contract` defines the tabular column contract in `code.csv` and valid plus malformed RFC 4180 roundtrip vectors in `test.csv`.
- Nested `sample_microseconds` lists are encoded inside a quoted comma-delimited field, and absent optional values use empty cells.

## Trade-offs

- Compactness and universal spreadsheet and database support come at the expense of no native typing, no nested structures, and dialect disagreements over delimiters, quoting, and missing-value markers.
