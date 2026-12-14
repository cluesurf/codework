# H0

H0 is a self-hosted native programming language designed for AI agents rather than human readers. Functions use arity-prefixed headers, positional registers, prefix operations, and instructions encoded in the Unicode Hangul syllable block, compiling directly to Windows x64 PE, Linux x64 ELF, and bare-metal RV64 executables without LLVM or an external linker.

## Implementation notes

- Upstream public repository: [h0lang/h0](https://github.com/h0lang/h0).
- The `01-hello-world` starter files follow the upstream `examples/hello.h0` byte-output notation (`>+1` and byte-slice stdout write) and separate a pure greeting helper stub in `code.h0` from the entry program in `test.h0`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Direct machine-code emission and scoped agent editing commands keep builds self-contained with zero C toolchain dependency.
- Positional registers, whitespace-sensitive tab syntax, and seed-only self-hosting make manual auditing and cold-start agent generation demanding.
