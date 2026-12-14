# T-SQL

T-SQL (Transact-SQL) is Microsoft SQL Server's procedural and analytical dialect of SQL. It combines relational queries, window functions, recursive common table expressions, temporary tables, and batch-delimited stored procedures.

## Implementation notes

- Each `code.sql` defines a stored procedure with `CREATE OR ALTER PROCEDURE` and `SET NOCOUNT ON` so result sets emit only query rows.
- Each `test.sql` creates session-scoped `#` temporary tables, loads deterministic fixtures, imports `code.sql` through the `sqlcmd` `:r` directive, and invokes the procedure.
- `02-group-aggregate` computes exact group medians with `PERCENTILE_CONT(0.5) WITHIN GROUP (...) OVER (PARTITION BY language)` inside a common table expression before aggregating `COUNT` and `AVG`.
- `03-join-or-traverse` uses a cycle-guarded recursive common table expression capped by `OPTION (MAXRECURSION 100)` and explicit `Latin1_General_BIN` collation for ASCII tie-breaking.

## Trade-offs

- Window-only percentile functions and case-insensitive default collations require explicit CTE staging and binary collations to guarantee deterministic cross-engine results.
