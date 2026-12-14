# codework

Cross-language benchmark suite and verification harness for [code.surf](https://code.surf).

Every measurement describes one specific implementation running under one declared set of conditions. `codework` benchmarks implementations rather than languages as monoliths, keeps every source and generated dataset inspectable, verifies correctness independently before reporting timings, and separates build cost, runtime speed, peak memory, and source metrics.

## Core benchmark suite

Eight benchmarks cover the major capability axes of modern programming languages while remaining concise enough for emerging languages to implement cleanly.

| # | Directory | Primary focus | Verification rule |
| --- | --- | --- | --- |
| 01 | `01-hello-world` | Startup, compilation, executable size, baseline RSS | Exact `Hello, world!` output |
| 02 | `02-prime-sieve` | Loops, arrays, mutation, integer arithmetic | Exact `<count> <last_prime> <sum>` for arbitrary CLI limit `N` |
| 03 | `03-binary-trees` | Recursive heap allocation, GC / ARC / ownership drop | Exact tree checksums across depth sweep `4..max_depth` |
| 04 | `04-word-frequency` | Strings, maps, ASCII tokenization, deterministic sort | Exact sorted top-`K` word counts plus total and unique counts |
| 05 | `05-matrix-multiplication` | Dense `f64` numerics, memory layout, cache locality | Trace, sum, and corner values within `1e-5` of reference product |
| 06 | `06-expression-evaluator` | ADTs, pattern matching, lexical scope, error handling | Exact `ok <value>` and structured `error <kind>` across valid and invalid ASTs |
| 07 | `07-concurrent-tasks` | Async/threads, bounded concurrency, HTTP I/O, timeouts | Exact sorted job results, checksum, and server-observed concurrency bound |
| 08 | `08-image-processing` | Binary `P6`->`P5` pipeline (luma, resize, 5x5 Gaussian, 3x3 Sobel, normalize) | Valid binary `P5` PGM with per-pixel delta `<= 1` against reference |

## Repository layout

All top-level directories follow ClueSurf 4-letter naming:

- `base/<language>/` — One directory per language containing `language.json`, `readme.md` (overview doc), `features/<feature>.md` (standardized feature docs), and `benchmarks/<id>/` (`01-hello-world/` through `08-image-processing/`). Each benchmark folder separates the pure algorithm (`code.<ext>`, displayed on `code.surf` and measured separately in `codeSource`) from the runnable CLI harness (`test.<ext>`, which imports `code.<ext>`, parses arguments, supports `--iterations <k>`, and prints verified output). Legacy single-file `main.<ext>` entries remain supported during migration. See [CONTRIBUTING.md](./CONTRIBUTING.md) to submit a new language or update via pull request.
- `code/hello-world/` — Cross-language Hello World corpus (1,000+ languages) with deterministic `index.json` manifest for syntax testing and `code.surf` catalog seeding.
- `code/hello-world-run/` — Cross-language Hello World corpus with per-language `extension` and `run_command` metadata.
- `code/polyglot-code/` — Compact 27-language side-by-side comparison solving the same three tasks (greeting, Fibonacci, recursive factorial).
- `rule/<benchmark>/` — Centrally maintained `specification.md` and `benchmark.json` defining exact input formats, algorithms, and tolerances.
- `task/` — Verification harness: deterministic input generator (`generate.ts`), controlled local HTTP server (`server.ts`), independent validators (`validate.ts`), source metrics (`metrics.ts`), corpus importers (`import-hello-world.ts`, `import-corpora.ts`), and unified verifier/runner (`run.ts`).
- `tool/runner/` — Low-overhead Rust measurement binary (`test`, built to `tool/runner/target/release/test`) using direct POSIX `fork`/`execvp`/`wait4` and `clock_gettime(CLOCK_MONOTONIC_RAW)` to capture wall time, user/system CPU time, peak RSS (`ru_maxrss`), and context switches with zero shell or wrapper overhead.
- `test/` — Harness and validator checks.
- `note/` — Public methodology, implementation categories, and submission rules.

## Running verification and benchmarks

Requires Node 24+ (or `tsx`) and whichever language toolchains you want to verify locally. Missing toolchains are reported honestly as `toolchain_missing`.

```bash
# Verify correctness on a reserved build host (never run timed benchmarks on the laptop)
node /Users/lancepollard/base/crew/cluesurf/deck/codework/task/run.ts

# Verify one language or one benchmark
node /Users/lancepollard/base/crew/cluesurf/deck/codework/task/run.ts --language rust
node /Users/lancepollard/base/crew/cluesurf/deck/codework/task/run.ts --language typescript --benchmark 08-image-processing

# Run timed repetitions (optionally with steady-state --iterations) and write JSON report into tmp/
node /Users/lancepollard/base/crew/cluesurf/deck/codework/task/run.ts --runs 5 --iterations 10 --profile bench --output /Users/lancepollard/base/crew/cluesurf/deck/codework/tmp/report.json
```

## Acknowledgments

- **[leachim6/hello-world](https://github.com/leachim6/hello-world)** by Mike Donaghy (`leachim6`) and contributors (MIT License). The cross-language Hello World corpus in `code/hello-world/` is adapted from their collection. Thank you for maintaining one of the most comprehensive open collections of Hello World programs on the web. See `code/hello-world/UPSTREAM-LICENSE` for the full MIT license notice.
- **[MdSagorMunshi/hello-world-in-every-language](https://github.com/MdSagorMunshi/hello-world-in-every-language)** and contributors (MIT License). The `run_command` and extension-annotated Hello World corpus in `code/hello-world-run/` is adapted from their collection. See `code/hello-world-run/UPSTREAM-LICENSE`.
- **[rayyan-anwar/polyglot-code](https://github.com/rayyan-anwar/polyglot-code)** by Rayyan Anwar (MIT License). The 27-language matched 3-task comparison in `code/polyglot-code/` is adapted from their repository. See `code/polyglot-code/UPSTREAM-LICENSE`.

## License

Apache-2.0. See [LICENSE](./LICENSE). Third-party corpora under `code/` retain their upstream licenses.
