# Contributing to codework

Thank you for contributing to `codework`. This repository is the open, pull-request-driven source for programming language profiles, standardized feature guides, and verified cross-language benchmarks published on [code.surf](https://code.surf).

Every language entry, feature example, and benchmark implementation enters through a pull request here rather than through browser editing on `code.surf`. Every pull request gets reviewed against the live specs and receives a clear response.

## Start small and contribute in pieces

You do not need to finish an entire language, all eight benchmarks, or every feature guide in one pull request. Incremental contributions are encouraged and normal:

- A first pull request can be as small as `language.json`, a short `readme.md`, and `01-hello-world`.
- You can add benchmarks one at a time, fill in `features/*.md` gradually, or contribute a single benchmark fix for a language someone else started.
- Unimplemented benchmarks and unwritten feature notes are completely fine and are never treated as a reason to hold up a clean partial PR.

## Inclusion criteria

`codework` aims to document and verify real programming languages broadly and fairly. A language qualifies if it has a public specification, compiler, interpreter, prover, or toolchain that a reviewer can inspect and verify independently.

We welcome:

- **General-purpose and systems languages** across every paradigm (imperative, functional, object-oriented, logic, array, concatenative, actor-based, or multi-paradigm).
- **Emerging and newly designed languages** alongside established ones, provided the implementation is reproducible from public instructions or releases.
- **Domain-specific languages, proof assistants, query languages, markup and schema formats, build languages, hardware description languages, and experimental languages.** Languages outside the executable general-purpose model are never penalized for tasks that do not fit them. They can contribute a language profile (`readme.md`), standardized feature guides (`features/*.md`), and any applicable benchmarks while leaving non-applicable tasks unimplemented until their domain pack opens.

We do **not** gate inclusion on:

- **Origin story or founding year.** Languages that evolved over years or shifted design focus are judged on what their current implementation and specification actually do today.
- **Popularity, star counts, or corporate backing.** Small independent languages are reviewed under the exact same technical bar as widely deployed ones.

What is out of scope:

- Frameworks, libraries, SDKs, editor plugins, or prompt wrappers that are not programming languages, dialects, or formal notations in their own right.
- Benchmark submissions whose outputs are precomputed, hardcoded, or routed through external services instead of executing the specified algorithm locally.
- Promotional write-ups that read as marketing copy instead of neutral technical documentation.

## Ways to contribute

Pick the pull request template that matches your change:

- **Add a new language** ([`add-language.md`](./.github/PULL_REQUEST_TEMPLATE/add-language.md)) to create `base/<slug>/` with `language.json`, `readme.md`, and verified benchmarks or feature guides.
- **Add or update benchmarks** ([`update-benchmark.md`](./.github/PULL_REQUEST_TEMPLATE/update-benchmark.md)) to implement missing benchmarks, migrate legacy `main.<ext>` entries to the `code.<ext>` and `test.<ext>` split, fix edge cases, or tune an implementation under an accurately declared category and tag set.
- **Add or improve docs and features** ([`update-docs.md`](./.github/PULL_REQUEST_TEMPLATE/update-docs.md)) to write or refine `base/<slug>/readme.md`, add standardized `features/<feature-slug>.md` guides, or clarify benchmark specifications under `rule/`.

## Directory layout

Each language lives in one directory at `base/<slug>/`. Use a lowercase kebab-case slug with no spaces (for example `rust`, `typescript`, `common-lisp`, `idris-2`).

```text
base/<slug>/
  language.json                # manifest: metadata, category, tags, build and run commands
  readme.md                    # concise neutral overview and implementation notes
  features/
    <feature-slug>.md          # optional standardized feature explanation and code example
  benchmarks/
    01-hello-world/
      code.<ext>               # pure algorithm displayed on code.surf (source_lines / source_bytes)
      test.<ext>               # CLI harness calling code.<ext> (harness_lines / harness_bytes)
    02-prime-sieve/
      code.<ext>
      test.<ext>
    ...
    08-image-processing/
      code.<ext>
      test.<ext>
```

Keep one pull request focused on one language, one benchmark family, or one documentation update so review stays fast and readable.

## Manifest schema (`language.json`)

Every language under `base/<slug>/` must include a valid `language.json` matching `LanguageManifest` in `tool/runner/src/main.rs`:

```json
{
  "slug": "rust",
  "name": "Rust",
  "category": "standard",
  "tags": ["multithreaded", "ownership", "aot", "standard_library"],
  "entry": "test.rs",
  "codeEntry": "code.rs",
  "testEntry": "test.rs",
  "versionCommand": ["rustc", "--version"],
  "buildCommand": ["rustc", "-O", "{source}", "-o", "{artifact}"],
  "runCommand": ["{artifact}"]
}
```

### Field reference

| Field | Required | Type | Purpose |
| --- | --- | --- | --- |
| `slug` | Yes | `string` | Lowercase kebab-case identifier matching the folder name `base/<slug>/`. |
| `name` | Yes | `string` | Display name shown on `code.surf` and runner output. |
| `category` | Yes | `"standard" \| "idiomatic" \| "optimized"` | Primary comparison category declared for the implementation. |
| `tags` | Yes | `string[]` | Orthogonal execution and runtime traits declared independently from category. |
| `entry` | Yes | `string` | Fallback entry file name (for example `test.rs`) used when `testEntry` is absent. |
| `codeEntry` | Recommended | `string` | Pure algorithm file (for example `code.rs`) displayed on `code.surf` and measured as `source_lines` and `source_bytes`. |
| `testEntry` | Recommended | `string` | CLI test harness file (for example `test.rs`) executed by the Rust runner (`tool/runner/`) and measured as `harness_lines` and `harness_bytes`. |
| `extraFiles` | Optional | `string[]` | Additional local helper files inside the benchmark directory included in total `source` metrics. |
| `versionCommand` | Yes | `string[]` | Command array used to detect whether the toolchain is installed and record its first version line. |
| `buildCommand` | Optional | `string[]` | Build command array executed in the benchmark directory before running. Omit for interpreted languages. |
| `runCommand` | Yes | `string[]` | Command array used to run each verified test case. Case arguments and `--iterations <k>` are appended automatically. |
| `artifactFile` | Optional | `string` | Output artifact filename inside `{buildDirectory}` used for `{artifact}` and `binary_bytes` measurement. Defaults to `program`. |

### Command template placeholders

The native Rust runner (`tool/runner/`) expands placeholders inside `buildCommand` and `runCommand`:

| Placeholder | Expands to |
| --- | --- |
| `{source}` | Full path to `testEntry` when present, otherwise `entry`. |
| `{code}` | Full path to `codeEntry` when present, otherwise `{source}`. |
| `{benchmark}` | Benchmark directory id (for example `02-prime-sieve`). |
| `{benchmarkDirectory}` | Full path to the active benchmark directory. |
| `{buildDirectory}` | Scratch build directory created under `tmp/build/<slug>/<benchmark>/`. |
| `{artifact}` | Output binary path `{buildDirectory}/<artifactFile>`. |
| `{rootDirectory}` | Repository root path. |

Use the full unabbreviated placeholder names (`{benchmarkDirectory}`, `{buildDirectory}`, `{rootDirectory}`) in all new manifests.

### Categories and tags

Pick one primary `category` and declare every relevant execution property in `tags`:

- `standard` follows the prescribed algorithm and comparable data representation using only the language's standard library. Use this as the default for fair cross-language comparisons.
- `idiomatic` reflects everyday production style in the language while preserving exact output rules.
- `optimized` uses explicit performance engineering (manual arenas, SIMD, custom allocators, multi-threading, or unsafe escape hatches) disclosed openly via `tags`.

Standard tag vocabulary:

`single_threaded`, `multithreaded`, `async`, `simd`, `gpu`, `distributed`, `standard_library`, `external_dependencies`, `native_extensions`, `unsafe`, `manual_memory`, `garbage_collected`, `reference_counted`, `ownership`, `jit`, `aot`, `interpreted`.

If an implementation uses `unsafe`, external libraries, native FFI bindings, SIMD, or multi-threading, declare those tags accurately in `language.json`.

## Separating `code.<ext>` and `test.<ext>`

New benchmark submissions should separate pure problem logic from CLI plumbing:

1. **`code.<ext>`** contains only the algorithm or domain solution. Keep command-line parsing, fixture file loading, timing loops, and stdout formatting out of this file whenever the language allows clean separation. `code.surf` renders this file directly in side-by-side comparisons and records its line and byte counts separately under `source_lines` and `source_bytes`.
2. **`test.<ext>`** imports or includes `code.<ext>`, parses positional CLI arguments from the spec, loads input fixtures once, handles `--iterations <k>` when passed (running the core computation `k` times and printing the verified output of the final iteration), and writes the exact stdout expected by `tool/runner/src/validate.rs`.

Example (`base/rust/benchmarks/02-prime-sieve/`):

`code.rs`:

```rust
pub fn sieve_primes(limit: usize) -> (u64, u64, u64) {
    if limit < 2 {
        return (0, 0, 0);
    }

    let mut is_prime = vec![1u8; limit + 1];
    is_prime[0] = 0;
    is_prime[1] = 0;

    let mut p = 2usize;
    while p * p <= limit {
        if is_prime[p] != 0 {
            let mut m = p * p;
            while m <= limit {
                is_prime[m] = 0;
                m += p;
            }
        }
        p += 1;
    }

    let mut count: u64 = 0;
    let mut last_prime: u64 = 0;
    let mut sum: u64 = 0;

    for (n, &flag) in is_prime.iter().enumerate().skip(2) {
        if flag != 0 {
            let val = n as u64;
            count += 1;
            last_prime = val;
            sum += val;
        }
    }

    (count, last_prime, sum)
}
```

`test.rs`:

```rust
mod code;

use std::env;

fn main() {
    let limit: usize = env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(1_000_000);

    let (count, last_prime, sum) = code::sieve_primes(limit);
    println!("{} {} {}", count, last_prime, sum);
}
```

For languages whose compiler or interpreter has no straightforward local file import mechanism, `buildCommand` or `runCommand` may combine `{code}` and `{source}` in `{buildDirectory}`, or explain in `readme.md` why a single entry file is required.

## Language profiles and feature guides

### `base/<slug>/readme.md`

Give readers a concise, first-hand technical overview of the language and its implementation choices in `codework`. A strong `readme.md` is short (roughly 100 to 300 words) and covers:

- What the language is and what execution model it uses (typing, memory management, compilation or runtime target).
- Concrete implementation notes for the benchmarks in this repo (compiler flags, memory strategy, concurrency primitives, networking stack, or known toolchain quirks).
- Honest limitations or trade-offs where the language strains under real tasks.

### `base/<slug>/features/<feature-slug>.md`

Optional standardized feature guides explain how a language handles one canonical capability using clear prose and a small self-contained code example. Use kebab-case filenames matching the standardized feature catalog on `code.surf`:

| Group | Feature slugs |
| --- | --- |
| Types | `static-typing`, `type-inference`, `generic-types`, `sum-types`, `null-safety` |
| Syntax | `named-arguments`, `pattern-matching`, `significant-indentation` |
| Errors | `error-propagation` |
| Memory | `memory-safety`, `immutability-default` |
| Concurrency | `structured-concurrency` |
| Tooling | `formatter`, `language-server`, `package-manager` |
| Deployment | `native-compilation`, `webassembly-target` |

State plainly whether a feature is built into the language, provided by a standard or third-party library, requires a workaround, or is unsupported.

### Tone and what never to hardcode

Write as a clear technical reference, not an advertisement:

- Prefer concrete, verifiable wording ("statically typed", "reference counted", "deterministic drop", "bounded worker pool") over promotional adjectives ("blazing fast", "elegant", "revolutionary", "world-class").
- Verify every factual claim against primary language documentation or actual compiler behavior.
- Never hardcode GitHub star counts, contributor counts, package counts, or self-reported benchmark timings inside `readme.md` or `features/*.md`. Timing data is measured independently and published separately on `code.surf`.
- Never include local machine paths, usernames, or private hostnames anywhere in manifests, scripts, or docs.

## Verifying locally before opening a PR

Before opening a pull request, run the harness unit tests and the verifier for your language:

```bash
# Build and test the native Rust POSIX runner
make build
make test

# Verify every implemented benchmark for your language
make verify LANGUAGE=<slug>

# Or run timed repetitions for your language
make bench LANGUAGE=<slug> RUNS=5
```

Optional steady-state check if your `test.<ext>` harness supports `--iterations`:

```bash
tool/runner/target/release/test verify --language <slug> --benchmark 02-prime-sieve --iterations 5
```

Checklist before submitting:

- Every implemented benchmark reports `PASS` against the exact rules in `rule/<benchmark>/specification.md`.
- No benchmark makes external network calls (only local loopback calls to the controlled HTTP server URL passed into `07-concurrent-tasks`).
- No benchmark hardcodes fixture inputs, expected answers, or lookup tables tailored to the verification profile.
- No build artifacts, `tmp/` reports, or unrelated language folders are modified in the diff.

If you do not have a toolchain installed locally for a pure documentation PR, say so explicitly in the PR description.

## Review process

Maintainers review every pull request across four criteria:

1. **Spec compliance.** Does every implemented benchmark follow `rule/<benchmark>/specification.md` and pass `make verify` independently, including edge cases and hidden seeds?
2. **Honest classification.** Do `category`, `tags`, `buildCommand`, and `codeEntry`/`testEntry` accurately reflect what the implementation does?
3. **Source clarity.** Is `code.<ext>` readable and free of harness clutter so side-by-side comparisons on `code.surf` stay fair?
4. **Neutral accuracy.** Are `readme.md` and `features/*.md` technically accurate, free of promotional hype, and honest about trade-offs?

### Editorial pass

Some merged or near-ready submissions receive a small editorial commit from a maintainer before or shortly after merge. Typical edits cover manifest normalization, clarifying an execution tag, trimming promotional phrasing, or fixing formatting in `readme.md`. Your implementation strategy, technical explanation, and voice stay yours, and every editorial edit is explained in the pull request thread. If an edit misstates a technical detail, comment in the thread and we will fix it.

### Affiliation disclosure

ClueSurf maintains both `codework` and [Term](https://term.surf). `base/term/` is held to the exact same benchmark specifications, independent validators, anti-gaming rules, and review gates as every other language in this repository. External language authors and maintainers are encouraged to note their affiliation in their PR description for transparency, and maintainer submissions are welcome.

## Licensing and conduct

By opening a pull request in `codework`, you agree to license your contributed code and documentation under the repository's **Apache-2.0** license (see [LICENSE](./LICENSE)). Do not copy benchmark implementations or documentation from third-party repositories with incompatible licenses or without proper attribution.

Keep pull request discussions direct, technical, and respectful. Disagreements about algorithms, specs, or categories are resolved with evidence and reproducible tests.
