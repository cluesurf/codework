# jq

jq is a functional, stream-oriented JSON query and transformation language implemented as a standalone C bytecode virtual machine. Filters compose left to right through pipes, supporting selection, projection, grouping, user-defined functions, and iterative fixed-point loops.

## Implementation notes

- Each `code.jq` defines pure filter functions without hardcoding fixture data.
- Each `test.jq` loads `code.jq` via `include "code";`, supplies inline JSON fixtures, runs with `jq -n -r -L {benchmarkDirectory}`, and emits deterministic tab-separated rows.
- `02-group-aggregate` computes exact group counts, means, and medians over sorted numeric arrays.
- `03-join-or-traverse` builds hash indices with `from_entries` for machine joins and uses `until` for cycle-safe breadth-first dependency reachability.

## Trade-offs

- Composable JSON pipelines keep filtering, grouping, and nested transforms compact and self-contained.
- Large multi-table joins and graph traversals materialize intermediate arrays and objects in memory because jq has no query planner or persistent index structures.
