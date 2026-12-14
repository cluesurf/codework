# Codework

Open cross-language benchmark suite, feature reference, and verification harness for [code.surf](https://code.surf).

Every measurement in Codework describes one concrete implementation running under one declared set of conditions. Every source file and generated dataset is inspectable, every output is verified independently before any timing is accepted, and build time, runtime speed, peak memory, and pure algorithm size are reported separately.

Every real programming language is welcome here, from mainstream systems and scripting languages to emerging compilers, proof assistants, query languages, hardware description languages, and experimental dialects. Submissions are judged strictly on verifiable code, accurate documentation, and honest declarations.

## Benchmarks

Eight shared benchmarks exercise the core capability axes of executable languages while staying small enough for new and emerging languages to implement cleanly.

| # | Benchmark | Focus | Verification rule |
| --- | --- | --- | --- |
| 01 | Hello World | Startup, compilation, binary size, baseline memory | Exact greeting output |
| 02 | Prime Sieve | Loops, arrays, mutation, integer arithmetic | Exact count, last prime, and sum for any limit N |
| 03 | Binary Trees | Recursive allocation, GC, ARC, ownership drop | Exact tree checksums across depth sweep |
| 04 | Word Frequency | Strings, hash maps, ASCII tokenization, sorting | Exact sorted top-K counts, total, and unique count |
| 05 | Matrix Multiplication | Dense 64-bit floats, memory layout, cache locality | Trace, sum, and corners within 1e-5 of reference |
| 06 | Expression Evaluator | Algebraic types, pattern matching, lexical scope, errors | Exact values and structured error kinds across ASTs |
| 07 | Concurrent Tasks | Async or threads, bounded concurrency, HTTP, timeouts | Exact sorted results, checksum, and concurrency bound |
| 08 | Image Processing | Binary P6 to P5 pipeline (luma, resize, blur, Sobel) | Valid P5 PGM within per-pixel delta of 1 |

## Structure

Each language lives in its own folder under the base directory. Every benchmark splits the pure problem solution (displayed on [code.surf](https://code.surf)) from the command-line test harness so readers inspect clean algorithms without argument-parsing clutter.

```text
codework/
├── base/
│   └── <language>/
│       ├── language.json               Manifest, build flags, and run command
│       ├── readme.md                   Neutral technical overview and trade-offs
│       ├── features/
│       │   └── <feature>.md            Standardized language feature guides
│       └── benchmarks/
│           └── <benchmark>/
│               ├── code.<ext>          Pure algorithm shown on code.surf
│               └── test.<ext>          CLI harness that invokes code.<ext>
├── rule/                               Benchmark specs and machine-readable rules
├── task/                               Fixtures, HTTP job server, validators, runner
├── tool/runner/                        Native Rust POSIX measurer (wait4 + monotonic clock)
├── code/                               Third-party Hello World and polyglot corpora
├── note/                               Public methodology and fairness rules
└── test/                               Harness and validator self-tests
```

## Verification

Timing and peak memory are measured by the native Rust POSIX runner (zero shell overhead, direct wait4 and monotonic clock). The orchestration harness generates deterministic fixtures, runs the local HTTP job server, validates outputs, and delegates every timed run to the Rust binary.

```bash
# Build and test the native Rust POSIX runner
make build
make test

# Measure any single executable directly with the Rust binary
tool/runner/target/release/test --runs 5 -- ./program 1000000

# Verify every benchmark for one language
make verify LANGUAGE=rust

# Run timed repetitions and write a canonical JSON report
make bench LANGUAGE=rust RUNS=5 OUTPUT=tmp/report.json
```

Published timings on [code.surf](https://code.surf) are measured independently on dedicated hardware under controlled conditions. Do not commit local report JSON files in pull requests.

## Report format

Running with an output path writes a versioned snake-case JSON report with exact integer units (microseconds for time, kilobytes for memory, bytes for file and binary sizes):

```json
{
  "schema_version": 1,
  "machine": {
    "slug": "mac-mini-m5-pro",
    "label": "Mac mini M5 Pro",
    "processor": "Apple M5 Pro",
    "architecture": "arm64",
    "operating_system": "darwin",
    "memory_gigabytes": 64,
    "core_count": 15
  },
  "suite_run": {
    "id": "uuid-v4",
    "profile": "bench",
    "runs": 5,
    "iterations": 1,
    "runner_version": "codework-runner/0.1.0"
  },
  "results": [
    {
      "language": "rust",
      "benchmark": "02-prime-sieve",
      "status": "pass",
      "median_microseconds": 3369,
      "peak_memory_kilobytes": 2976,
      "build_microseconds": 97300,
      "source_lines": 31
    }
  ]
}
```

## Contributing

All language profiles, feature examples, and benchmark implementations enter [code.surf](https://code.surf) through pull requests here.

- [Contributing guide](./CONTRIBUTING.md) covers inclusion criteria, manifest fields, splitting pure code from harnesses, and the review process.
- [Methodology](./note/methodology.md) defines categories, execution tags, measurement boundaries, and anti-gaming rules.
- [Pull request templates](./.github/PULL_REQUEST_TEMPLATE/) provide checklists for adding a language, updating benchmarks, or improving docs.

## Acknowledgments

- [leachim6/hello-world](https://github.com/leachim6/hello-world) by Mike Donaghy and contributors (MIT License), adapted into the Hello World corpus.
- [MdSagorMunshi/hello-world-in-every-language](https://github.com/MdSagorMunshi/hello-world-in-every-language) and contributors (MIT License), adapted into the run-annotated Hello World corpus.
- [rayyan-anwar/polyglot-code](https://github.com/rayyan-anwar/polyglot-code) by Rayyan Anwar (MIT License), adapted into the matched three-task comparison corpus.

## License

Apache-2.0. See [LICENSE](./LICENSE). Third-party corpora retain their upstream licenses.
