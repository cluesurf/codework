# PL/SQL

PL/SQL is Oracle Database's procedural extension to SQL, structured around Ada-inspired blocks, packages, cursors, strongly typed records, and pipelined table functions.

## Implementation notes

- Each `code.sql` declares SQL object types, collection types, and a pipelined function (`PIPELINED` with `PIPE ROW`) that streams projected or aggregated rows without materializing full client buffers.
- Each `test.sql` configures SQL*Plus session options, creates fixture tables, inserts deterministic records, loads `code.sql` with `@code.sql`, and queries the pipelined function via `TABLE(...)`.
- `02-group-aggregate` uses Oracle's built-in `MEDIAN` aggregate alongside `COUNT` and `AVG`.
- `03-join-or-traverse` uses hierarchical `CONNECT BY NOCYCLE PRIOR` traversal combined with `MIN(LEVEL)` and a relational join against `machines`.

## Trade-offs

- Tight integration with SQL cursors and bulk operations keeps server-side data processing compact, while schema-level object types and package boilerplate add ceremony compared to standalone query languages.
