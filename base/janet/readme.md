# Janet

Janet is a functional and imperative programming language and bytecode interpreter built in C99 with cooperative fibers, an integrated non-blocking event loop (`ev`/`net`), PEG pattern matching, and compact mutable byte buffers.

## Benchmark setup

- Toolchain check: `janet -v`
- Execution: `janet {source}`
- Benchmarks: `01-hello-world` through `08-image-processing` under `benchmarks/`, using only Janet's built-in standard library (`ev`, `net`, `buffer`, `math`, `int/s64`).
