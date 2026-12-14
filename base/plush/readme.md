# Plush

Provide a clean, readable scripting language with built-in graphics, audio, and actor parallelism for teaching, games, and creative coding. Combines a compact register-based bytecode interpreter written in Rust with lock-free actor parallelism, explicit mutable bindings (let var), and built-in SDL2 graphics and audio primitives.

## Implementation notes

- Upstream public repository: [maximecb/plush](https://github.com/maximecb/plush).
- Plush executes `.psh` programs on a compact register-based VM in Rust with lock-free actor parallelism and bundled SDL2 graphics and audio support.
- Bindings are immutable by default (`let`) and opt into mutability via `let var`.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Minimal VM internals and integrated creative-coding libraries make experimentation fast across Linux, macOS, and Windows.
- An interpreted dynamic runtime without JIT compilation limits peak CPU-bound performance.
