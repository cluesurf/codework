# Semauri

Semauri is a statically typed language implemented in Rust that expresses immutable bindings, functions, collection pipelines, and assertions as period-terminated plain-English-inspired `.suri` statements. Console printing works by default while sensitive effects such as secure randomness or AI model calls require explicit `--allow` capability permissions inspectable via `semauri effects`.

## Implementation notes

- Upstream public repository: [edujbarrios/semauri](https://github.com/edujbarrios/semauri).
- `01-hello-world` adapts the upstream `benches/hello.suri` and `examples/hello_console.suri` statements into `code.suri` and `test.suri`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Plain-English phrasing paired with static checking, built-in formatting, and explicit capability inspection makes small scripts and agent plans easy to audit.
- Sentence-style syntax is more verbose than symbolic languages, and execution runs through a Rust interpreter rather than ahead-of-time native compilation.
