# Contributing to codework

`codework` is the open, PR-driven repository for programming language profiles, feature examples, and verified cross-language benchmarks displayed on [code.surf](https://code.surf).

Every change goes through a pull request here rather than through in-browser editing on `code.surf`.

## Directory layout for one language

Create one directory at `base/<language>/` (lowercase kebab-case slug):

```text
base/<language>/
  language.json                # metadata, tags, compiler/runtime commands
  readme.md                    # concise introduction and design overview
  features/
    <feature-slug>.md          # standardized feature explanation + idiomatic code
  benchmarks/
    01-hello-world/
      code.<ext>               # pure algorithm (displayed on code.surf)
      test.<ext>               # CLI harness importing code.<ext> (--iterations)
    02-prime-sieve/
      code.<ext>
      test.<ext>
    ...
    08-image-processing/
      code.<ext>
      test.<ext>
```

## Separating `code.<ext>` and `test.<ext>`

1. **`code.<ext>`** holds ONLY the pure algorithm or problem implementation (zero `argv` parsing, zero benchmark loop boilerplate). This is the exact file displayed on `code.surf` and measured separately in `codeSource` metrics.
2. **`test.<ext>`** imports and calls `code.<ext>` (or concatenates it for languages without file imports), parses CLI arguments, loads input fixtures once, supports `--iterations <k>` when passed, and prints the exact verified output specified under `rule/<benchmark>/specification.md`.

## `language.json` contract

```json
{
  "slug": "rust",
  "name": "Rust",
  "category": "standard",
  "tags": ["multithreaded", "ownership", "aot", "standard_library"],
  "entry": "main.rs",
  "codeEntry": "code.rs",
  "testEntry": "test.rs",
  "versionCommand": ["rustc", "--version"],
  "buildCommand": ["rustc", "-O", "{source}", "-o", "{artifact}"],
  "runCommand": ["{artifact}"]
}
```

## Verifying before opening a PR

Run the correctness verifier for your language (requires Node 24+ and your language's toolchain):

```bash
node task/run.ts --language <language>
```

Every implemented benchmark must report `PASS` with zero external network calls (other than the controlled local HTTP server in `07-concurrent-tasks`) and zero precomputed answers. Timed benchmark results are executed independently on ClueSurf's dedicated benchmark hardware and are not committed to this repository.
