# Benchmark Methodology

`codework` follows the `code.surf` benchmark rules so results stay comparable, inspectable, and resistant to gaming.

## Implementation categories

Every implementation declares one primary category in its language manifest or benchmark metadata:

- `standard`: Prescribed algorithm and comparable data representation using only the language's standard library. Default category for cross-language comparison.
- `idiomatic`: Everyday production style for the language, allowed to use standard ecosystem idioms.
- `optimized`: High-effort performance tuning (manual arenas, SIMD, custom allocators, multi-threading, or GPU) disclosed explicitly via orthogonal tags.

## Orthogonal characteristics

Each implementation declares its execution tags independently:

`single_threaded`, `multithreaded`, `async`, `simd`, `gpu`, `distributed`, `standard_library`, `external_dependencies`, `native_extensions`, `unsafe`, `manual_memory`, `garbage_collected`, `reference_counted`, `ownership`, `jit`, `aot`, `interpreted`.

## Anti-gaming rules

1. **External deterministic inputs**: Programs receive dataset sizes, seeds, input paths, and local HTTP URLs on the command line. Hardcoding expected outputs fails immediately when the harness runs hidden seeds and boundary cases.
2. **Independent validation**: Every run is checked by `task/validate.ts` against a reference computation or exact algebraic invariants before any timing is accepted.
3. **Observed concurrency verification**: Benchmark `07-concurrent-tasks` hits a controlled local HTTP service (`task/server.ts`) that records peak simultaneous in-flight requests and verifies the client respected the configured concurrency bound while achieving real concurrency.
4. **Honest measurement boundaries**: Every report records compile time separately from execution wall time (median and IQR across runs), peak resident memory (RSS when OS counters are available), executable size, source bytes, non-empty source lines, and estimated lexical tokens.
5. **No silent substitution**: Missing compilers are reported as `toolchain_missing`. Failing runs are reported with full stderr and validator diagnostics.
