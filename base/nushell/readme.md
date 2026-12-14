# Nushell

Nushell is a typed, structured-data shell written in Rust. Instead of passing untyped byte streams between stages, Nushell pipelines pass structured tables, records, lists, and typed scalars through built-in relational and statistical commands.

## Implementation notes

- Each `code.nu` exports typed custom pipeline commands (`export def ...`) operating directly on structured tables.
- Each `test.nu` imports `code.nu` via `use code.nu *`, builds deterministic inline table literals, invokes the command, and formats tab-separated rows.
- `02-group-aggregate` uses native `group-by language --to-table`, `math avg`, `math median`, and `sort-by average_microseconds language`.
- `03-join-or-traverse` combines native relational table `join` with an explicit breadth-first frontier loop to compute shortest dependency depths.

## Trade-offs

- Native table columns, joins, and statistical reducers eliminate fragile delimiter parsing across pipeline stages.
- Immutable closure capture rules require copying mutable loop bindings into `let` values before `where` filters, and pre-1.0 syntax revisions can shift minor command flags between releases.
