# Regex

Regular expressions define finite-automaton patterns for matching, validating, and extracting structured spans from text streams. The implementations here use standard Rust-compatible linear-time regex syntax with named capture groups, evaluated by `rg` (ripgrep).

## Implementation notes

- Each `code.regex` contains a single pure regular expression pattern with named capture groups.
- Each `test.sh` runs `rg -N -o -f "$1"` with capture-group replacement templates over deterministic text fixtures.
- `01-filter-project` encodes the strict numeric bound `median_microseconds < 50000` directly inside the finite automaton via `[1-4][0-9]{4}|[1-9][0-9]{0,3}|0`, rejecting `50000` and above without post-filtering.

## Trade-offs

- Linear-time DFA and NFA engines guarantee worst-case `O(n)` scanning without catastrophic backtracking.
- Regular languages cannot perform arithmetic aggregation, sorting, relational joins, or transitive graph closure, so `02-group-aggregate` and `03-join-or-traverse` use `code.regex` strictly for typed field extraction and delegate aggregation and reachability to POSIX `awk` and `sort` in `test.sh`.
