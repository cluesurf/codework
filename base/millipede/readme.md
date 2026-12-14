# Millipede

Millipede is a heavily restricted low-level language embedded in Lean 4 by Graydon Hoare with LLM agents. Every `mp def` elaborates to both a monomorphic intermediate term and an ordinary Lean function so specifications, linear resource rules, and per-step cost bounds can be proved in Lean before a Lean compiler function writes static native ELF, Mach-O, or PE bytes directly.

## Implementation notes

- Upstream public repository: [graydon/millipede](https://github.com/graydon/millipede).
- Because Millipede is embedded in Lean 4 without heap allocation or general-purpose standard CLI printing, `01-hello-world` provides a starter stub expressing the fixed byte greeting in `code.lean` and an entry wrapper in `test.lean`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Direct Lean-to-bytes compilation eliminates LLVM, assembler, and linker trust gaps and records remaining assumptions in an explicit ledger beside each binary.
- The author notes it is an exploratory prototype with slow compilation, large output binaries, and strict restrictions excluding heap, recursion, closures, and concurrency.
