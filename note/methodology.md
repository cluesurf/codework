# Benchmark Methodology

`codework` defines the verification and measurement rules behind [code.surf](https://code.surf) so cross-language comparisons stay reproducible, inspectable, and resistant to gaming.

## Guiding principles

1. **Benchmark implementations, not languages as monoliths.** Every result records the exact compiler or runtime version, build flags, implementation category, and execution tags.
2. **Correctness before speed.** No timing sample is accepted unless every verification case passes independent validation in `task/validate.ts`.
3. **Separate evaluation layers.** Rather than collapsing unrelated traits into one leaderboard rank, `codework` separates three independent layers.
   - **Conformance.** Accepts valid inputs, rejects invalid inputs, and matches the specification.
   - **Capability.** Completes representative domain tasks with deterministic reference validation.
   - **Performance.** Wall time, peak memory, build cost, binary size, and source size, measured only after conformance and capability pass and compared only within matching hardware and runtime conditions.
4. **Match the benchmark to the language.** The eight core algorithm benchmarks (`01-hello-world` through `08-image-processing`) target executable general-purpose languages. Non-executable or domain-specific languages (proof assistants, query languages, markup formats, build languages, hardware description languages) are never forced into irrelevant workloads and mark tasks outside their model as `not_applicable`.

## Implementation categories

Every language manifest declares one primary `category`:

- `standard` follows the prescribed algorithm and comparable data representation using only the language's standard library. This is the default baseline for cross-language comparison.
- `idiomatic` uses everyday production style for the language while honoring exact input and output contracts.
- `optimized` permits high-effort tuning (manual arenas, SIMD, custom allocators, multi-threading, or unsafe blocks) disclosed explicitly through orthogonal tags.

## Orthogonal characteristics

Execution and runtime properties are recorded independently from category via `tags`:

`single_threaded`, `multithreaded`, `async`, `simd`, `gpu`, `distributed`, `standard_library`, `external_dependencies`, `native_extensions`, `unsafe`, `manual_memory`, `garbage_collected`, `reference_counted`, `ownership`, `jit`, `aot`, `interpreted`.

## Measurement architecture

### Low-overhead execution runner (`tool/runner/`)

When built (`cargo build --release --manifest-path tool/runner/Cargo.toml`), `task/run.ts` delegates timed executions to the Rust POSIX measurement binary at `tool/runner/target/release/test`. That runner spawns each target directly via `fork` and `execvp`, times execution with `clock_gettime(CLOCK_MONOTONIC_RAW)`, and reads kernel accounting (`wait4` / `rusage`) for peak resident set size (`ru_maxrss`), user and system CPU time, and context switches without shell wrapper noise. When the Rust binary has not been built locally, `task/run.ts` falls back to `/usr/bin/time` where available.

### Reported metrics

Every verified report records separate dimensions instead of blending them:

| Dimension | Fields and behavior |
| --- | --- |
| Build cost | `build_microseconds` measured once per benchmark build, separate from runtime execution |
| Execution timing | `median_microseconds`, `minimum_microseconds`, `maximum_microseconds`, `mean_microseconds`, `standard_deviation_microseconds`, interquartile range (`iqrMs`), and raw per-run samples across `--runs <n>` |
| Steady-state mode | Optional `--iterations <k>` forwarded to `test.<ext>` harnesses when separating steady-state compute from cold process startup |
| Memory and artifact size | `peak_memory_kilobytes` (peak RSS) and compiled `binary_bytes` when a build artifact is produced |
| Algorithm vs harness size | `codeSource` measures only the pure algorithm file (`code.<ext>`) in bytes, non-empty lines, and lexical tokens, recorded separately from full harness metrics (`harness_lines`, `harness_bytes`) |

### Dedicated hardware discipline

Official timings published on `code.surf` are collected on dedicated benchmark hardware running one isolated sweep at a time with full machine metadata (`processor`, `architecture`, `operating_system`, `operating_system_version`, `memory_gigabytes`, `core_count`, and `runner_version`) recorded alongside every suite run. Pull requests contribute verified source code and docs, never self-reported timing files.

## Anti-gaming rules

1. **External deterministic inputs.** Programs receive sizes, seeds, file paths, and local HTTP URLs on the command line. Hardcoding expected outputs fails immediately on boundary cases and hidden seeds.
2. **Independent validation.** Every output is checked by `task/validate.ts` against reference computations or algebraic invariants before any timing sample is kept.
3. **Observed concurrency bounds.** Benchmark `07-concurrent-tasks` talks to a controlled local HTTP server (`task/server.ts`) that measures actual simultaneous in-flight requests and verifies both real parallelism and adherence to the configured concurrency limit.
4. **No silent substitution.** Missing toolchains are reported as `toolchain_missing`. Build failures, runtime errors, and output mismatches are surfaced with full diagnostics rather than skipped silently.
5. **Equal gates for every language.** Every language in `base/`, including ClueSurf's own language (`base/term/`), passes through the exact same specifications, validators, and measurement runner.
