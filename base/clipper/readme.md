# Clipper

Clipper (CA-Clipper 5.x) is a compiled, dynamically typed xBase language introduced by Nantucket Corporation that added lexically scoped codeblocks (`{ |x| ... }`), `LOCAL` lexical variables, `BEGIN SEQUENCE` / `RECOVER USING` exception handling, nested dynamic arrays, and C-style `#define` preprocessing. This suite targets pure Clipper 5.x standard functions compiled ahead of time via Harbour (`hbmk2`), preserving Clipper 5 compatibility without relying on Harbour-only hash extensions.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure Clipper 5.x library calls (`Array`, `AFill`, `AAdd`, `ASort`, `MemoRead`, `OutStd`, `PCount`, and `BEGIN SEQUENCE`).
- `hbmk2 -q -o{artifact} {source} {code}` links pure `FUNCTION` modules in `code.prg` directly with `PROCEDURE Main(...)` CLI harnesses in `test.prg`.
- `02-prime-sieve` uses a dense boolean array (`AFill(Array(nLimit + 1), .T.)`) with exact numeric prime accumulation.
- `03-binary-trees` allocates nested two-element Clipper arrays (`{ MakeTree(d - 1), MakeTree(d - 1) }`) with `NIL` leaves to exercise Clipper's garbage-collected array heap.
- `04-word-frequency` implements a pure Clipper open-addressed hash table over parallel arrays and sorts entries via `ASort()` with a deterministic codeblock comparator.
- `05-matrix-multiplication` multiplies dense row-major IEEE-754 arrays in `i-k-j` order with exact 6-decimal formatting normalizing `-0.000000`.
- `06-expression-evaluator` uses Clipper `BEGIN SEQUENCE` / `BREAK` / `RECOVER USING` error handling to report all five structured error tags cleanly.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard Clipper 5.x is single-threaded with no built-in concurrent HTTP pool or binary image pipeline. Pure Clipper 5.x lacks a native hash map type, requiring explicit open-addressed array tables for word frequency indexing.
