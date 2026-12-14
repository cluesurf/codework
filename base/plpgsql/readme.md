# PL/pgSQL

PL/pgSQL is PostgreSQL's built-in block-structured procedural language for stored functions, triggers, and server-side query routines. It extends SQL with strongly typed variables, loops, exception handlers, cursors, and set-returning functions (`RETURNS TABLE` and `RETURN QUERY`).

## Implementation notes

- Each `code.sql` defines a pure `LANGUAGE plpgsql` set-returning function that encapsulates query logic and parameter validation.
- Each `test.sql` creates session-scoped temporary tables, loads deterministic fixtures, imports `code.sql` via `\i`, and invokes the function through `psql`.
- `02-group-aggregate` uses PostgreSQL's ordered-set aggregate `PERCENTILE_CONT(0.5) WITHIN GROUP` for exact median computation.
- `03-join-or-traverse` uses a procedural breadth-first traversal loop with an explicit visited array joined against machine metadata.

## Trade-offs

- Executing procedural logic inside PostgreSQL eliminates client-server round trips for multi-step queries, while requiring a live PostgreSQL instance and adding function invocation overhead compared to single-statement SQL.
