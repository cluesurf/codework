# Zen C

Write ergonomic systems programs with type inference, generics, traits, pattern matching, and built-in tests that transpile cleanly into portable GNU C and C11. Lowers high-level constructs such as generics, Option and Result types, RAII destructors, and impl blocks into readable C11 code while bundling a LibTCC JIT REPL, LSP server, and Cosmopolitan APE portable builds.

## Implementation notes

- Upstream public repository: [Zuhaitz-dev/zenc-lang](https://github.com/Zuhaitz-dev/zenc-lang).
- Zen C compiles `.zc` files to human-readable GNU C and C11 via `zc`, bundling a LibTCC JIT REPL (`zc-repl`), LSP (`zc-lsp`), and doc generator (`zc-doc`).
- It also supports Cosmopolitan Libc Actually Portable Executable builds (`zc.com`) across x86-64 and ARM64.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Direct C11 code generation keeps C ABI compatibility exact and makes generated output inspectable.
- Manual memory management without a borrow checker leaves pointer safety up to the developer.
