# V

V is a statically typed compiled systems and application language focused on fast compilation, simple syntax, value safety, and minimal runtime overhead.

## Toolchain

Benchmarks compile ahead-of-time via `v -prod` using only the V standard library.

## Implementation notes

- Memory management uses V's default production allocation strategy with typed arrays, maps, and heap references for `03-binary-trees`.
- Concurrency in `07-concurrent-tasks` and `08-image-processing` uses `spawn` OS threads, `sync.Mutex`, and `net` TCP sockets with per-job deadlines.
- Text and binary parsers operate over byte slices (`[]u8`) and UTF-8 strings from `os`.
