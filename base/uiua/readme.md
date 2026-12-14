# Uiua

Uiua is a stack-based, concatenative array programming language written in Rust. It combines rank-polymorphic multidimensional arrays, immutable reference-counted copy-on-write storage, explicit stack signatures, and built-in map and string-formatting primitives with zero external packages.

## Implementation notes

- Implements six applicable core benchmarks (`01-hello-world` through `06-expression-evaluator`) targeting the `uiua run --no-format` CLI runtime.
- Each `test.ua` imports pure definitions from its sibling `code.ua` using Uiua's native module syntax (`~ "code.ua" ~ ...`), parses positional arguments and `--iterations` from `&args`, and writes stdout via `&p`.
- `02-prime-sieve` marks composite indices over a dense boolean array with `⍢` loops. `03-binary-trees` builds recursive boxed pair arrays. `05-matrix-multiplication` computes dense matrix products via `⊞(/+×) ⊙⍉` and normalizes negative zero to `0.000000`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard Uiua does not expose a general bounded-concurrency HTTP client pool with per-request deadlines or raw `P6`/`P5` Netpbm CLI pipeline primitives. Stack-based recursive AST evaluation in `06-expression-evaluator` also requires explicit state threading compared to array reductions.
