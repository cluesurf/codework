# Shell

POSIX Shell (`sh`) composes line-oriented text pipelines over standard input and output streams using small, portable utilities (`awk`, `sort`). The implementations in this directory run in strict POSIX mode (`bash --posix`) without non-standard shell extensions.

## Implementation notes

- Each `code.sh` defines a pure POSIX shell pipeline function operating on tab-separated input from standard input.
- Each `test.sh` sources `code.sh`, feeds deterministic heredoc fixtures into the pipeline function, and pins `LC_ALL=C` so string comparisons and tie-breaking follow exact ASCII byte order.
- `02-group-aggregate` sorts passing records by language and runtime before computing exact counts, means, and medians in a single streaming `awk` pass.
- `03-join-or-traverse` builds associative lookup arrays and runs a breadth-first queue in POSIX `awk` to compute shortest-hop reachability joined with machine metadata.

## Trade-offs

- Text pipelines compose directly across standard Unix utilities with zero third-party dependencies.
- Delimiter-based streams have no static schema checking and incur process-spawn overhead for each pipeline stage.
