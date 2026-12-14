# Abla

Unify application logic, code generation, build scripts, and custom embedded DSL parsers inside one statically typed language with capability-gated compile-time evaluation. Runs checked ordinary Abla functions during compilation via # prefixes and library-defined $subparser blocks while self-hosting into libc-free static LLVM binaries.

## Implementation notes

- Upstream public repository: [AndreBaltazar8/ablac](https://github.com/AndreBaltazar8/ablac).
- Abla (`ablac`) is a self-hosted LLVM compiler written in Abla with Kotlin-inspired syntax, `#` compile-time evaluation, and library-defined `$subparser` blocks.
- Compile-time execution requires explicit capabilities declared in `abla.toml` or `#compilerGrant(...)`, and Linux builds link statically without libc.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Running ordinary typed code and custom subparsers inside compilation replaces external codegen scripts.
- Pre-release status means syntax, bootstrap stages, and standard library APIs continue to evolve.
