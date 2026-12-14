# Osprey

Write portable application logic once with checked algebraic effects and compile natively via LLVM to macOS, Windows, iOS, Android, WebAssembly, and GPU targets. Restricts mutability strictly to handler-owned cells for algebraic effects while lowering multiple surface syntax flavors (brace default, ML, Python, TypeScript, and Dart) into one shared typed AST.

## Implementation notes

- Upstream public repository: [Nimblesite/osprey](https://github.com/Nimblesite/osprey).
- Osprey is implemented in Rust and compiles via LLVM to native binaries, WebAssembly (with `--memory=arc`), mobile platforms, and GPU targets.
- It enforces checked algebraic effects (`effect`, `perform`, `handle`) and supports multiple surface syntax flavors sharing one AST.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Explicit effect handlers make mocking I/O and targeting different UI or compute backends clean and type-checked.
- Disallowing ordinary mutable variables outside effect handlers requires adapting imperative idioms.
