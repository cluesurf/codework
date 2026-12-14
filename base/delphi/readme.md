# Delphi

Statically typed Object Pascal dialect compiling to native machine code with manual memory management and deterministic value semantics.

## Toolchain

Compiled in Delphi compatibility mode with Free Pascal (`fpc -Mdelphi -O3`).

## Benchmarks

- `01-hello-world` — Native startup and stdout baseline.
- `02-prime-sieve` — Dense byte array Sieve of Eratosthenes with `Int64` accumulation.
- `03-binary-trees` — Recursive heap-allocated record pointers (`New` and `Dispose`).
- `04-word-frequency` — Open-addressed FNV-1a hash table with deterministic ASCII sorting.
- `05-matrix-multiplication` — Dense 64-bit `Double` matrix multiplication in `i-k-j` order.
- `06-expression-evaluator` — Recursive-descent S-expression parser, lexical scope stack, and structured `EEvalError` handling.
- `07-concurrent-tasks` — `TThread` worker pool with non-blocking POSIX `Sockets` and `fpSelect` per-job deadlines.
- `08-image-processing` — Row-tiled multithreaded `P6` PPM to `P5` PGM pipeline with Rec. 601 grayscale, bilinear resize, 5x5 Gaussian blur, Sobel edges, and normalization.
