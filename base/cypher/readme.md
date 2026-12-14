# Cypher

Cypher (openCypher) is a declarative property-graph query language built around ASCII-art node and relationship patterns, pipeline `WITH` clauses, aggregations, and variable-length path matching.

## Implementation notes

- Each `code.cypher` contains a standalone read query executed through `cypher-shell --format plain`.
- Each `test.sh` seeds deterministic graph nodes and relationships before running the pure query file from `code.cypher`.
- `02-group-aggregate` computes `count`, `avg`, and exact median via `percentileCont(..., 0.5)` with deterministic ordering.
- `03-join-or-traverse` joins `(:Language)-[:RUNS_ON]->(:Machine)` with bounded variable-length traversal `[:DEPENDS_ON*1..10]` and computes minimum hop depth via `min(length(path))`.

## Trade-offs

- Relationship pattern matching expresses multi-hop traversals concisely without explicit recursive tables or join chains.
- Variable-length paths without explicit bounds or shortest-path constraints can expand exponentially on dense cyclic graphs, and execution requires a running property-graph server.
