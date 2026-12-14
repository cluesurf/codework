# Revia

Revia is an MPL-2.0 graph-first agent-native programming language designed for agent-authored software and human semantic governance. Programs compile from compact `.re` syntax into deterministic UID-tagged canonical semantic graphs where capabilities, effects, errors, and resources are explicit.

## Implementation notes

- Upstream public repository: [regrevia/Revia](https://github.com/regrevia/Revia).
- The repository ships a native Rust translator and VM alongside a Node reference toolchain. The `01-hello-world` files use the upstream `test/golden/canonical-hello.re` canonical graph and `examples/hello.re` compact program.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Canonical graph identity and versioned capability declarations make generated interfaces and audits deterministic across agent edits.
- Pre-release candidates currently provide native VM evidence only for Linux x64 (glibc 2.39+) and Windows x64, with macOS and arm64 native targets still pending.
