# Raku

Raku (formerly Perl 6) is a gradually typed, multi-paradigm language running on Rakudo and MoarVM with first-class parser grammars, arbitrary-precision integers (`Int`), native typed arrays (`buf8`, `num64`), and built-in asynchronous concurrency (`Promise`, `Channel`, `IO::Socket::Async`).

## Implementation notes

- Implements all eight general-purpose benchmarks (`01-hello-world` through `08-image-processing`) with reusable module routines in `code.rakumod` and CLI harnesses in `test.raku` loaded via `raku -I {benchmarkDirectory}`.
- `02-prime-sieve` uses native `buf8` dense byte buffers and arbitrary-precision `Int` accumulation for exact 64-bit prime sums.
- `05-matrix-multiplication` and `08-image-processing` use native `num64` arrays (`array[num64]`) and binary `Buf` reads and writes.
- `07-concurrent-tasks` uses Raku's built-in `IO::Socket::Async`, `Promise.anyof`, `Promise.in`, and bounded worker `Promise` pools with zero external modules.

## Trade-offs

Rich built-in concurrency primitives, Unicode and byte buffers, and concise data-processing operators cover every benchmark without third-party dependencies, while MoarVM startup latency and dynamic dispatch overhead increase runtime on tight numeric loops compared to AOT native languages.
