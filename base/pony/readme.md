# Pony

Pony is an ahead-of-time compiled, actor-model language with reference capabilities (`iso`, `trn`, `ref`, `val`, `box`, `tag`) for compile-time data-race freedom, per-actor garbage collection, and asynchronous network and timer primitives.

## Benchmark setup

- Toolchain check: `ponyc --version`
- Build: `ponyc -o {buildDirectory} {benchmarkDirectory}`
- Execution: `{buildDirectory}/{benchmark}`
- Benchmarks: `01-hello-world` through `08-image-processing` under `benchmarks/`, using only Pony's built-in standard library (`collections`, `files`, `net`, `time`).
