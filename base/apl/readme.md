# APL

APL is a dynamically typed, rank-polymorphic array programming language built around terse glyph primitives, right-to-left evaluation, higher-order operators, and multi-dimensional homogeneous or nested arrays. This suite targets GNU APL (`apl`), an open-source ISO/IEC 13751 interpreter with 64-bit integers and IEEE-754 double-precision floats.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) using standard GNU APL primitives, `⎕FIO` file access, and `⎕ARG` command-line argument handling with zero external workspaces.
- `runCommand` loads `code.apl` before `test.apl` via repeated `-f` flags so pure function definitions stay completely separated from CLI parsing and `--iterations` loops.
- `02-prime-sieve` marks composite indices over a boolean vector. `03-binary-trees` allocates nested boxed pairs. `05-matrix-multiplication` uses APL's built-in inner product `A +.× B` and diagonal transpose `1 1⍉C` while translating high-minus `¯` to ASCII `-`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard GNU APL is single-threaded without built-in concurrent HTTP pools or standard binary image I/O pipelines. Scalar recursive parsing in `06-expression-evaluator` is also more verbose than rank-polymorphic array reductions.
