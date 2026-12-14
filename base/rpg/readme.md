# RPG

ILE RPG IV (`**FREE`) is IBM's statically typed procedural language for IBM i midrange servers. Modern free-form RPG replaces legacy fixed-column specifications with structured `dcl-proc` subprocedures, 64-bit `int(20)` integers, 64-bit IEEE-754 `float(8)` values, dynamic heap allocation (`%alloc` and `dealloc`), and direct C runtime binding (`extproc`).

## Implementation notes

- Compiled natively on IBM i via `CRTRPGMOD` and bound with `CRTPGM` (`QTEMP/CODE` and `QTEMP/TEST`), keeping exported `nomain` subprocedures in `code.rpgle` and CLI/parameter handling plus `printf` output in `test.rpgle`.
- `02-prime-sieve` allocates a dense byte flag buffer on the heap via `%alloc` and accumulates the exact prime sum in 64-bit `int(20)`.
- `03-word-frequency` reads input files via POSIX IFS C prototypes (`open`/`read`/`close`), tokenizes ASCII letters, hashes into an open-addressed table, and sorts deterministically with mergesort.
- `04-matrix-multiplication` performs dense `float(8)` `i-k-j` matrix multiplication and formats exact 6-decimal output through `snprintf`.

## Trade-offs

- Tight DB2 for i integration, packed decimal accuracy, and high-throughput ILE native compilation suit enterprise ERP workloads.
- Execution depends on IBM i (OS/400) hardware and system compilers, and standard RPG lacks built-in generic hash tables or resizable collections.
