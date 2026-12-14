# K

K is a terse, dynamically typed array and dictionary language in the APL lineage designed for compact in-memory vector processing. This suite targets `ngn/k`, an open-source C implementation featuring reference-counted vectors, 64-bit signed integers, IEEE-754 doubles, and first-class dictionaries.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure `ngn/k` primitives and zero external libraries.
- Because `ngn/k` loads scripts directly from file arguments without a relative module search path, `buildCommand` concatenates `code.k` and `test.k` into `{buildDirectory}/program.k` before execution, keeping pure algorithm code completely separated from the CLI harness in `test.k`.
- `02-prime-sieve` marks multiples in an integer flag vector and sums primes in 64-bit integer arithmetic. `03-binary-trees` allocates nested pair lists. `05-matrix-multiplication` computes dense matrix products via `a(+/*)/:+b`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard `ngn/k` is single-threaded with no built-in concurrent HTTP client library or binary image pipeline primitives. Deep recursive parsing in `06-expression-evaluator` also prioritizes explicit clarity over K's vectorized array idioms.
