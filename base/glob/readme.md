# Glob

Glob patterns express filesystem pathname matching using wildcard segments (`*`), character classes (`[0-4]`, `[0-9]`), single-character matches (`?`), and recursive directory traversal (`**` via `globstar`).

## Implementation notes

- Each `code.glob` contains a single pathname pattern without shell logic.
- Each `test.sh` creates a deterministic fixture directory layout in a temporary folder, reads `code.glob`, and expands it with `bash` pathname expansion (`shopt -s nullglob globstar`).
- `01-filter-project` encodes both `status == 'pass'` and `median_microseconds < 50000` directly in the glob pattern `results/*/*/pass/0[0-4][0-9][0-9][0-9][0-9].json` over zero-padded microsecond filenames.
- `03-join-or-traverse` matches nested dependency chains under `graph/term/` with the recursive globstar pattern `graph/term/**/depends/*.edge`.

## Trade-offs

- Pathname globs match structured directory trees with minimal syntax and no backtracking risk.
- Glob syntax cannot perform numeric arithmetic, aggregation, sorting, or relational joins by itself, so `02-group-aggregate` and metadata joining in `03-join-or-traverse` rely on `test.sh` to summarize matched paths.
