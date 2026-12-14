# Fid Deployment

Compilation strategies virtual machines targets and binary distribution.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in
- Reference: https://fid-lang.org/docs

Compile without an operating system allocator or standard library runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://fid-lang.org/docs

Compile source code ahead of time into standalone native machine-code executables.

## Reproducible deterministic binaries

- Feature slug: `reproducible-deterministic-binaries`
- Support: built in
- Reference: https://fid-lang.org/docs

Produce bit-for-bit identical output artifacts from identical source inputs.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in
- Reference: https://fid-lang.org/docs

Write and bootstrap the language compiler in the language itself.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in
- Reference: https://fid-lang.org/docs

Execute scripts directly from source text or syntax trees without an explicit build step.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in
- Reference: https://fid-lang.org/docs

Compile into another high-level target language such as JavaScript C or Rust.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in
- Reference: https://fid-lang.org/docs

Compile modules directly to portable WebAssembly binaries for browsers and WASI.
