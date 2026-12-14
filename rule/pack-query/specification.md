# Query, Transform, and Pattern Domain Pack

Applies to relational query, graph query, observability query, JSON/XML transform, pattern, and shell pipeline languages (`sql`, `plpgsql`, `plsql`, `tsql`, `graphql`, `sparql`, `cypher`, `gremlin`, `promql`, `kql`, `jq`, `jmespath`, `jsonata`, `xpath`, `xquery`, `xslt`, `regex`, `glob`, `shell`, `nushell`).

## Tasks
- `01-filter-project`: Filter benchmark records (`status == 'pass'` and `median_microseconds < 50000`) and project `(language, benchmark, median_microseconds)`.
- `02-group-aggregate`: Group passing results by `language`, compute count and average/median runtime, and order deterministically (fastest first, tie-break `language` ASCII ascending).
- `03-join-or-traverse`: Join languages with machine metadata or traverse dependency edges to compute transitive reachability / nested transforms.
