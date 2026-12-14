# Smalltalk

Pure object-oriented, dynamically typed language where every value is an object and computation proceeds through message passing.

## Toolchain

Executed with GNU Smalltalk (`gst`) in headless script mode (`gst main.st -a <args>`).

## Benchmarks

- `01-hello-world` — Startup and stdout baseline.
- `02-prime-sieve` — Dense `ByteArray` Sieve of Eratosthenes with arbitrary-precision integer sum.
- `03-binary-trees` — Recursive `TreeNode` allocation and garbage-collected sweep.
- `04-word-frequency` — Byte-level ASCII tokenization, `Dictionary` counting, and `SortedCollection` ordering.
- `05-matrix-multiplication` — Dense 64-bit `FloatD` matrix multiplication in `i-k-j` order.
- `06-expression-evaluator` — Recursive-descent S-expression parser, lexical `Dictionary` scope, and structured `Error` handling.
- `07-concurrent-tasks` — Cooperative green-thread worker pool (`Process` and `Semaphore`) with `Sockets` HTTP/1.1 I/O and `Delay` timeouts.
- `08-image-processing` — Binary `P6` PPM to `P5` PGM pipeline with Rec. 601 grayscale, bilinear resize, 5x5 Gaussian blur, Sobel edge magnitude, and normalization.
