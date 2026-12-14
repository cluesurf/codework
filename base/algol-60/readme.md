# ALGOL 60

ALGOL 60 is a statically typed, block-structured imperative language defined by the 1960 and 1963 Revised Reports using Backus-Naur Form. It introduced nested lexical scopes, recursive procedures, dynamic stack-allocated arrays, and call-by-name parameter passing.

## Implementation notes

- Compiled ahead of time with GNU MARST (`marst`), which translates Revised Report ALGOL 60 into C and links against `libalgol` and `libm`.
- Because Revised Report ALGOL 60 has no native file-include or module-import directive, `buildCommand` splices `code.alg` (pure `procedure` declarations) and `test.alg` (driver statements) into a single outer `begin ... end` block inside `{buildDirectory}`.
- `02-prime-sieve` splits the accumulated prime sum into high and low base-`1000000000` integer limbs so exact totals beyond 32-bit signed integers remain exact on all targets.
- `03-word-frequency` implements ASCII byte tokenization, an open-addressed hash table backed by integer character arenas, and iterative quicksort in pure ALGOL 60 arrays.
- `04-matrix-multiplication` allocates dynamic `real array` buffers sized at runtime from `N`, multiplies in `i-k-j` order, and formats fixed 6-decimal output through a dedicated formatting procedure.

## Trade-offs

- The original ALGOL 60 standard omitted portable I/O, command-line argument access, and mutable string types, so implementations rely on channel primitives (`ininteger`, `inreal`, `inchar`, `outstring`, `outinteger`) supplied by the runtime library.
- Lack of record types or heap allocation forces structured data such as hash table entries to live in parallel scalar arrays.
