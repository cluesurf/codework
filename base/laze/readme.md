# Laze

Laze is an experimental indentation-scoped language created by asking an LLM to design a minimal language for itself. A single Python bootstrap compiler (`laze/lazec.py`) parses punctuation-minimal `.laze` files, lowers them to C in memory, and pipes the generated C straight to `cc -O2`.

## Implementation notes

- Upstream public repository: [kerv/laze](https://github.com/kerv/laze).
- `01-hello-world` follows the exact `extern _write` / `extern _exit` greeting syntax from the upstream README, with a greeting helper stub in `code.laze` and the runnable program in `test.laze`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Indentation scoping and direct C piping keep the compiler tiny while producing fast native binaries capable of running a full NES emulator demo.
- It is a four-commit weekend experiment with no formal specification, module system, or published license file.
