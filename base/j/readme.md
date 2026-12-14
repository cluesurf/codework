# J

J is a dynamically typed, ASCII-syntax rank-polymorphic array language descended from APL. It supports tacit and explicit verb definitions, automatic rank agreement, reference-counted immutable arrays with in-place updates, 64-bit signed integers, and IEEE-754 double-precision floating point.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) targeting `jconsole` using only built-in foreigns (`1!:1`, `0!:0`) and standard verbs with zero external JAL packages.
- Each `test.ijs` loads its sibling `code.ijs` from the script directory derived from `1 { ARGV`, parses positional CLI arguments and `--iterations`, and exits with `exit 0`.
- `02-prime-sieve` marks composite indices in a boolean array and sums primes in 64-bit integer arithmetic. `03-binary-trees` allocates recursive boxed pairs. `05-matrix-multiplication` uses J's native inner product `A +/ . * B` and translates J's underscore minus `_` to ASCII `-`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard `jconsole` ships without a built-in multithreaded HTTP client pool or standard binary `P6`/`P5` image pipeline tooling. Recursive AST parsing in `06-expression-evaluator` is also more explicit than J's strengths in vectorized numerical transforms.
