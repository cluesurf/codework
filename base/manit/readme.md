# ManiT

ManiT is a systems programming language built on balanced ternary numbers (-1, 0, +1), Kleene three-valued logic (`True`, `Unknown`, `False`), `tif` three-way branching, and three-state `Result` types. Its Rust compiler `manitc` ships two backends: LLVM IR linked with `clang-19` and `runtime/manit_runtime.c` for native execution, and T3ISA with an assembler and cycle-accurate ternary emulator.

## Implementation notes

- Upstream public repository: [manishthatte/maniTC](https://github.com/manishthatte/maniTC).
- `language.json` targets the self-contained `manitc compile --target t3` and `manitc run-t3` path, while native execution compiles to LLVM IR and links against `runtime/manit_runtime.c`. `01-hello-world` adapts the upstream `examples/hello.mt` program in `code.mt` and `test.mt`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Balanced ternary arithmetic, trytes, and three-way control flow sit natively in the type system, standard library, and companion `thatteos` microkernel.
- Running ternary instructions on binary CPUs adds software emulation overhead, target photonic-ternary hardware remains patent-pending, and the compiler uses AGPL-3.0 with a runtime library exception.
