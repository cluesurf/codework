# KQL

KQL (Kusto Query Language) is a read-only, pipe-structured analytical query language designed for log, telemetry, and columnar table exploration in Azure Data Explorer and compatible Kusto engines.

## Implementation notes

- Each `code.kql` contains a pure pipe-delimited KQL query assuming bound tabular inputs (`BenchmarkResults`, `Machines`, `LanguageMachines`, `LanguageDependencies`, `Languages`).
- Each `test.sh` prepends inline `let ... = datatable(...)` fixture bindings before feeding `code.kql` into `kusto-cli`.
- `02-group-aggregate` uses `summarize` with `count()`, `avg()`, and `percentile(..., 50)` followed by deterministic `order by`.
- `03-join-or-traverse` builds an in-memory graph via `make-graph`, traverses bounded dependency paths with `graph-match`, and joins machine metadata using `join kind=inner`.

## Trade-offs

- Left-to-right pipe stages keep filtering, aggregation, and graph queries readable in execution order.
- KQL's `percentile()` uses T-Digest approximation on large datasets rather than an exact sort-based median, and running queries requires a Kusto cluster or local Kusto emulator.
