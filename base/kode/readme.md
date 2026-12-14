# Kode

Compile small, approachable statically typed programs with structured tasks, channels, and stable error codes directly into single native binaries with no VM or garbage collector. Pairs deterministic scope-exit reference counting and weak references with throw/try/catch/finally error handling, built-in test blocks, LSP, doc generation, and a self-hosted frontend.

## Implementation notes

- Upstream public repository: [ecocee/Kode](https://github.com/ecocee/Kode).
- Kode compiles `.kode` programs to standalone native binaries with scope-exit reference counting, `weak` references, tasks, channels, and `throw`/`try`/`catch`/`finally`.
- The toolchain bundles `kode run`, `kode build`, `kode test`, `kode fmt`, `kode lsp`, `kode doc`, and `kode explain`.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Deterministic reference counting avoids GC pauses and lifetime annotations while keeping binaries standalone.
- Reference cycles require explicit `weak` annotations, and Windows binaries are currently marked as a preview target.
