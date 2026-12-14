# PromQL

PromQL is Prometheus's functional time-series query language operating over labeled instant vectors, range vectors, and numeric scalars. Queries select metric series by label matchers, filter values with comparison operators, aggregate across label dimensions, and join series with vector-matching modifiers.

## Implementation notes

- Each `code.promql` holds the pure PromQL instant-vector expression.
- Each `test.yaml` is a native `promtool test rules` specification declaring deterministic `input_series` and `promql_expr_test` assertions executed offline without a running Prometheus server.
- `02-group-aggregate` verifies `avg by (language)`, `count by (language)`, and `quantile by (language) (0.5, ...)` over passing series.
- `03-join-or-traverse` joins benchmark series with machine metadata labels using `* on (machine_id) group_left (host, architecture)`.

## Trade-offs

- Vector label algebra handles time-series filtering, dimensional aggregation, and many-to-one metadata joins concisely.
- PromQL does not support recursive graph traversal, arbitrary string projection outside labels, or multi-column tabular result sets.
