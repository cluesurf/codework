# JMESPath

JMESPath is a deterministic, side-effect-free JSON query language with a formal specification implemented across Go, Python, Rust, and JavaScript. Expressions select, filter, flatten, sort, and reshape JSON documents without arbitrary user-defined functions or unbounded loops.

## Implementation notes

- Each `code.jmespath` holds a pure JMESPath expression evaluated through the `jp` Go reference CLI.
- Each `test.sh` pipes deterministic JSON fixtures into `jp -f "$1"`.
- `01-filter-project` chains two stable `sort_by` calls (`&language`, then `&median_microseconds`) to break runtime ties in ASCII order.

## Trade-offs

- Non-Turing-complete semantics guarantee bounded evaluation time on untrusted queries.
- The base specification omits dynamic `group_by`, arithmetic division for medians, deduplication, and arbitrary-depth graph recursion, so `02-group-aggregate` aggregates pre-bucketed language arrays with `length` and `avg`, and `03-join-or-traverse` flattens bounded nested dependency trees.
