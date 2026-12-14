# BQN

BQN is a modern array programming language in the APL family featuring first-class functions, lexical block scopes, explicit namespace exports (`⇐`), rank polymorphism, and an unambiguous glyph grammar where casing distinguishes functions, modifiers, and subjects. This suite targets CBQN (`bqn`), the reference C implementation with IEEE-754 double-precision arithmetic and garbage collection.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure BQN primitives and standard system values (`•Import`, `•args`, `•FChars`, `•FBytes`, `•Out`) with zero external libraries.
- Each `test.bqn` imports its sibling `code.bqn` via `•Import "code.bqn"` so pure algorithms exported with `⇐` remain separate from CLI argument parsing and `--iterations` loops.
- `02-prime-sieve` marks composites in a dense bit vector using structural under (`⌾`). `03-binary-trees` allocates recursive nested lists via self-reference `𝕊`. `05-matrix-multiplication` uses `(+´×)⌜` over rows and transposed columns while translating BQN high-minus `¯` to ASCII `-`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard CBQN is single-threaded without built-in concurrent HTTP networking or standard binary `P6`/`P5` image pipeline primitives. All numeric values share IEEE-754 `f64` representation, keeping integer sums exact up to 53 bits.
