# Grain

Grain is a statically typed, functional programming language that compiles directly to WebAssembly with WASI support. It combines ML-family algebraic data types, exhaustive pattern matching, reference-counted memory management, and a built-in standard library covering arrays, byte buffers, hash maps, and WASI file I/O.

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) targeting WASI WebAssembly with pure algorithms in `code.gr` imported by `test.gr`.
- `02-prime-sieve` uses `Bytes.make` for compact composite flags and `Int64` accumulation for exact 64-bit prime sums.
- `03-binary-trees` and `06-expression-evaluator` use Grain algebraic `enum` types (`TreeNode`, `Expression`) with exhaustive `match` dispatch and `Result` error tags.
- `04-word-frequency`, `05-matrix-multiplication`, and `06-expression-evaluator` read CLI files through `sys/process` and `sys/file` WASI APIs.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Grain targets single-threaded WASI Preview 1 modules without native HTTP client sockets or OS worker threads. Reference-counted WebAssembly binaries start quickly and stay self-contained while remaining bounded by WASI host capabilities.
