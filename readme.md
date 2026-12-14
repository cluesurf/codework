# Codework

Open cross-language benchmark suite, feature reference, and verification harness for [code.surf](https://code.surf).

Every measurement in Codework describes one concrete implementation running under one declared set of conditions. Every source file and generated dataset is inspectable, every output is verified independently before any timing is accepted, and build time, runtime speed, peak memory, and pure algorithm size are reported separately.

Every real programming language is welcome here, from mainstream systems and scripting languages to emerging compilers, proof assistants, query languages, hardware description languages, and experimental dialects. Submissions are judged strictly on verifiable code, accurate documentation, and honest declarations.

## Benchmarks

Codework evaluates languages across three layers: **Conformance** (exact spec and edge-case correctness), **Capability** (which domain packs apply natively), and **Performance** (wall time, peak memory, build time, and binary size). Languages are tested on the workloads that fit their domain and are never penalized for tasks outside it.

### Core general-purpose suite

Eight shared benchmarks currently implemented across general-purpose, systems, scripting, functional, and JVM/BEAM/.NET languages:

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

### Domain packs across language families

Languages outside the general-purpose CLI model are evaluated with dedicated domain packs designed for their execution model:

| Family | Example languages | Benchmark focus |
| --- | --- | --- |
| Query and database | SQL, Cypher, Datalog, SPARQL, GraphQL | Joins, recursive CTEs, aggregations, plan latency |
| Proof and formal | Lean, Rocq, Isabelle, Agda, Idris, Quint, TLA+ | Typechecking speed, kernel verification, model checking |
| GPU and array | CUDA, WGSL, Metal, Triton, Futhark, APL, BQN, Uiua | Kernel throughput, reductions, stencils, memory bandwidth |
| Smart contract and ZK | Solidity, Move, Cairo, Noir | Gas and constraint counts, proving time, verifier cost |
| Configuration and policy | Nix, CUE, Dhall, KCL, Pkl, Nickel, Rego, HCL | Evaluation latency, schema validation, diff determinism |
| Hardware description | Verilog, SystemVerilog, VHDL, Chisel, Clash | Simulation cycles, synthesis gate count, timing closure |
| Shell and pipeline | Bash, Zsh, Nushell, PowerShell, Awk | Stream parsing, process spawning, structured pipelines |
| Markup and typesetting | LaTeX, Typst, Markdown, CSS | Layout compile time, incremental rebuilds, output fidelity |
| Logic and constraint | Prolog, Mercury, MiniZinc, SMT-LIB | Search space pruning, unification, solver throughput |
| Scientific and numerical | Julia, R, Fortran, Chapel | Linear algebra, ODE integration, vectorized reductions |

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
├── tool/runner/                        Native Rust POSIX runner, validators, job server, and wait4 measurer
├── code/                               Third-party Hello World and polyglot corpora
└── note/                               Public methodology and fairness rules
```

## Installing toolchains

Language install scripts live under [`task/install.sh`](./task/install.sh) (macOS and Linux, zero dependencies, no Rust, Node, or Python required) and [`task/install.ps1`](./task/install.ps1) (Windows PowerShell). Recipes live in readable family files under [`task/install/languages/`](./task/install/languages/) and [`base/toolchains.json`](./base/toolchains.json), and every executed command is printed transparently before running.

```bash
# List available languages and their exact install commands
make install:languages LIST=1

# Check installed versions and missing commands across all or selected languages
make install:languages CHECK=1
make install:languages CHECK=1 NAME=c,rust,go,python,zig

# Preview exact commands without installing anything
make install:languages DRY_RUN=1 NAME=go,rust,zig,haxe,gleam
make install:languages DRY_RUN=1 FAMILY=systems

# Install specific languages, a family, or every registered language
make install:languages NAME=go,rust,zig
make install:languages FAMILY=systems
make install:languages ALL=1

# Or invoke the POSIX shell script directly (macOS, Linux, Git Bash, WSL)
sh task/install.sh --name go,rust,zig --dry-run
sh task/install.sh --family functional --manager brew
```

On Windows PowerShell, run [`task/install.ps1`](./task/install.ps1) directly:

```powershell
# List or inspect installed toolchains and resolved commands
pwsh task/install.ps1 -List
pwsh task/install.ps1 -Check -Name c,rust,go,python,zig

# Preview or install selected languages, a family, or all languages
pwsh task/install.ps1 -Name go,rust,zig -DryRun
pwsh task/install.ps1 -Name go,rust,zig
pwsh task/install.ps1 -Family systems -Manager scoop
pwsh task/install.ps1 -All
```

## Verification

The native Rust POSIX runner (`tool/runner/`) generates deterministic fixtures, hosts the local HTTP job server, validates every output independently, and measures wall time and peak memory directly via `fork`, `execvp`, `wait4`, and `CLOCK_MONOTONIC_RAW`.

```bash
# Build and test the native Rust POSIX runner
make build
make test

# Verify every benchmark for one language (or one target configuration and benchmark)
make verify LANGUAGE=rust
make verify LANGUAGE=term CONFIGURATION=rust BENCHMARK=02-prime-sieve

# Run timed repetitions and write a canonical JSON report
make bench LANGUAGE=rust RUNS=5 OUTPUT=tmp/report.json
make bench LANGUAGE=dart CONFIGURATION=aot BENCHMARK=02-prime-sieve RUNS=5 OUTPUT=tmp/report.json

# Or invoke the compiled Rust binary directly
tool/runner/target/release/test verify --language rust
tool/runner/target/release/test verify --language term --configuration rust --benchmark 02-prime-sieve
tool/runner/target/release/test bench --language rust --runs 5 --output tmp/report.json
tool/runner/target/release/test bench --language dart --configuration aot --benchmark 02-prime-sieve --runs 5 --output tmp/report.json
tool/runner/target/release/test measure --runs 5 -- ./program 1000000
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
      "configuration": "default",
      "configuration_label": null,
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
