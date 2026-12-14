# SQL

SQL is a declarative relational query language based on set algebra, predicate filtering, grouping, joins, window functions, and recursive common table expressions. The implementations in this directory target portable ANSI SQL executed in memory by SQLite.

## Implementation notes

- Each benchmark keeps the pure query in `code.sql` and places schema creation, deterministic fixture inserts, and output formatting inside `test.sql`.
- `02-group-aggregate` computes exact group medians without vendor-specific aggregate extensions by pairing `ROW_NUMBER()` and `COUNT()` window functions.
- `03-join-or-traverse` combines a cycle-guarded `WITH RECURSIVE` graph traversal with relational inner joins against machine metadata.

## Trade-offs

- Set-based queries remain concise and optimizer-friendly across relational engines, while recursive graph traversals rely on explicit path tracking to avoid infinite loops on cyclic graphs.
- Vendor dialects diverge on percentile aggregates, string concatenation operators, and strict type coercion, so portable queries favor standard window expressions.
