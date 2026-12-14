# Halis

Halis is a self-hosting, memory-safe systems language (`.hls`) with explicit call-graph effect tracking, move-based deterministic deallocation, checked arithmetic and bounds, channel-only task concurrency, and compile-time `tainted[T]` input tracking. The `hlc` compiler bootstraps itself byte for byte from a committed C snapshot and targets native executables and WebAssembly.

## Implementation notes

- Upstream public repository: [mhieuhonda/halis-lang](https://github.com/mhieuhonda/halis-lang).
- `code.hls` is taken directly from `examples/hello.hls` in the upstream repository, and `test.hls` uses the same `greet` and `main() -> int uses IO` structure to print `Hello, world!` via `hlc run`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Enforcing purity by default, nine explicit effects, taint barriers, and always-on overflow and bounds checks makes full-program capability auditing straightforward with `hlc --audit`.
- Explicit variable type annotations and non-optional runtime checks trade some syntax brevity and raw unchecked low-level control for predictable safety invariants.
