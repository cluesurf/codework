# Oberon

Oberon-07 is a minimalist, statically typed, garbage-collected systems language created by Niklaus Wirth and Jurg Gutknecht. It replaces separate interface files with `*` export markers on module declarations and supports record extension and strict type safety.

## Implementation notes

- Compiled ahead of time with OBNC (`obnc`), which compiles Oberon-07 modules via C and links against the Boehm garbage collector and the Oakwood standard library (`Out`, `Files`, `Args`).
- Each benchmark puts exported pure procedures and records inside `MODULE code` (`code.obn`) and CLI parsing, `--iterations` looping, file reading, and stdout printing inside `MODULE test` (`test.obn`).
- On 64-bit OBNC builds, `INTEGER` is 64-bit signed and `REAL` is 64-bit IEEE-754 double precision, keeping `02-prime-sieve` sums and `04-matrix-multiplication` arithmetic exact within spec.
- `03-word-frequency` implements ASCII tokenization, open-addressed hashing over fixed-bound word entries, and deterministic mergesort using pure Oberon-07 records and arrays.

## Trade-offs

- The compact specification keeps modules predictable and quick to compile.
- Strict Oberon-07 omits generics, dynamic array reallocation, and standard hash tables, requiring explicit upper bounds or linked structures in general workloads.
