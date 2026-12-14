# codework

Open cross-language benchmark suite, feature reference, and verification harness for [code.surf](https://code.surf).

Every measurement in `codework` describes one concrete implementation running under one declared set of conditions. The suite evaluates implementations rather than languages as monoliths, keeps every source file and generated dataset inspectable, verifies correctness independently before accepting any timing, and separates build cost, runtime speed, peak memory, and pure algorithm size.

Every real programming language is welcome here, from mainstream systems and scripting languages to emerging compilers, proof assistants, query languages, hardware description languages, and experimental dialects. Submissions are judged strictly on verifiable code, accurate documentation, and honest declarations rather than popularity or origin story.

## Core benchmark suite

Eight shared benchmarks cover the main capability axes of executable general-purpose languages while remaining concise enough for new and emerging languages to implement cleanly.

| # | Directory | Primary focus | Verification rule |
| --- | --- | --- | --- |
| 01 | `01-hello-world` | Startup, compilation, executable size, baseline RSS | Exact `Hello, world!` output |
| 02 | `02-prime-sieve` | Loops, arrays, mutation, integer arithmetic | Exact `<count> <last_prime> <sum>` for arbitrary CLI limit `N` |
| 03 | `03-binary-trees` | Recursive heap allocation, GC, ARC, ownership drop | Exact tree checksums across depth sweep `4..max_depth` |
| 04 | `04-word-frequency` | Strings, maps, ASCII tokenization, deterministic sort | Exact sorted top-`K` word counts plus total and unique counts |
| 05 | `05-matrix-multiplication` | Dense `f64` numerics, memory layout, cache locality | Trace, sum, and corner values within `1e-5` of reference product |
| 06 | `06-expression-evaluator` | Algebraic data types, pattern matching, lexical scope, errors | Exact `ok <value>` and structured `error <kind>` across valid and invalid ASTs |
| 07 | `07-concurrent-tasks` | Async or threads, bounded concurrency, HTTP I/O, timeouts | Exact sorted job results, checksum, and server-observed concurrency bound |
| 08 | `08-image-processing` | Binary `P6` to `P5` pipeline (luma, resize, 5x5 Gaussian, 3x3 Sobel, normalize) | Valid binary `P5` PGM with per-pixel delta `<= 1` against reference |

## Repository layout

Top-level directories use 4-letter names matching ClueSurf repository layout:

- `base/<language>/` holds one folder per language containing `language.json`, `readme.md`, optional standardized feature guides under `features/<feature>.md`, and benchmark folders under `benchmarks/<id>/`. Each benchmark separates the pure algorithm (`code.<ext>`, displayed on `code.surf` and measured as `source_lines` and `source_bytes`) from the CLI test harness (`test.<ext>`, which invokes `code.<ext>`, parses arguments, supports `--iterations <k>`, prints verified output, and is measured separately as `harness_lines` and `harness_bytes`).
- `code/hello-world/` holds an adapted cross-language Hello World corpus with a deterministic `index.json` manifest for syntax testing and catalog seeding.
- `code/hello-world-run/` holds a Hello World corpus annotated with file extensions and run commands.
- `code/polyglot-code/` holds a side-by-side comparison corpus solving three matched tasks (greeting, Fibonacci, recursive factorial).
- `rule/<benchmark>/` holds centrally maintained `specification.md` and `benchmark.json` files defining exact input formats, algorithms, and tolerances.
- `task/` holds the verification harness: deterministic input generation (`generate.ts`), controlled local HTTP job server (`server.ts`), independent validators (`validate.ts`), source and timing metrics (`metrics.ts`), corpus importers (`import-hello-world.ts`, `import-corpora.ts`), and unified verifier and runner (`run.ts`).
- `tool/runner/` holds the low-overhead Rust measurement binary (`test`, built to `tool/runner/target/release/test`) using direct POSIX `fork`, `execvp`, `wait4`, and `clock_gettime(CLOCK_MONOTONIC_RAW)` to capture wall time, user and system CPU time, peak RSS (`ru_maxrss`), and context switches without shell overhead.
- `test/` holds harness and validator unit tests.
- `note/` holds public benchmark methodology, categories, and verification rules.

## Running verification locally

Local verification requires Node 24+ and whichever language toolchains you want to check. Missing toolchains are reported honestly as `toolchain_missing`.

```bash
# Run harness and validator self-tests
npm test

# Verify one language across all implemented benchmarks
node task/run.ts --language rust

# Verify one benchmark for one language
node task/run.ts --language typescript --benchmark 08-image-processing

# Optional: build the low-overhead Rust POSIX measurer
cargo build --release --manifest-path tool/runner/Cargo.toml

# Run repeated verification or local timing into a scratch JSON report
node task/run.ts --language rust --runs 5 --iterations 10 --profile bench --output tmp/report.json
```

Official published timings on [code.surf](https://code.surf) are executed independently on dedicated benchmark hardware under identical conditions. Do not commit benchmark report JSON files in pull requests.

## Canonical report format (`schema_version: 1`)

When run with `--output <path>`, `task/run.ts` writes a `snake_case` JSON report containing three top-level structures:

- `machine`: `slug`, `label`, `processor`, `architecture`, `operating_system`, `operating_system_version`, `memory_gigabytes`, `core_count`.
- `suite_run`: UUIDv4 `id`, `profile` (`verify` or `bench`), `runs`, `iterations`, `runner_version`, and `creation.timestamp`.
- `results[]`: one entry per `(language, benchmark)` with `status` (`pass`, `build_error`, `runtime_error`, `output_mismatch`, `toolchain_missing`, `missing_implementation`), `toolchain_version`, exact integer microsecond timings (`build_microseconds`, `median_microseconds`, `minimum_microseconds`, `maximum_microseconds`, `mean_microseconds`, `standard_deviation_microseconds`, `sample_microseconds`), `binary_bytes`, `peak_memory_kilobytes`, `source_lines`, `source_bytes`, `harness_lines`, `harness_bytes`, and `error_message`.

## Contributing

All language profiles, feature examples, and benchmark updates enter [code.surf](https://code.surf) through pull requests in this repository.

- Read [CONTRIBUTING.md](./CONTRIBUTING.md) for inclusion rules, manifest schema, `code.<ext>` and `test.<ext>` layout, tone guidelines, and the review process.
- Read [note/methodology.md](./note/methodology.md) for categories, execution tags, measurement boundaries, and anti-gaming rules.
- Use the pull request templates under [.github/PULL_REQUEST_TEMPLATE/](./.github/PULL_REQUEST_TEMPLATE/) when opening a PR.

## Acknowledgments

- **[leachim6/hello-world](https://github.com/leachim6/hello-world)** by Mike Donaghy (`leachim6`) and contributors (MIT License). The cross-language Hello World corpus in `code/hello-world/` is adapted from their collection. See `code/hello-world/UPSTREAM-LICENSE` for the full notice.
- **[MdSagorMunshi/hello-world-in-every-language](https://github.com/MdSagorMunshi/hello-world-in-every-language)** and contributors (MIT License). The extension and run-command annotated Hello World corpus in `code/hello-world-run/` is adapted from their collection. See `code/hello-world-run/UPSTREAM-LICENSE`.
- **[rayyan-anwar/polyglot-code](https://github.com/rayyan-anwar/polyglot-code)** by Rayyan Anwar (MIT License). The matched three-task comparison in `code/polyglot-code/` is adapted from their repository. See `code/polyglot-code/UPSTREAM-LICENSE`.

## License

Apache-2.0. See [LICENSE](./LICENSE). Third-party corpora under `code/` retain their upstream licenses.
