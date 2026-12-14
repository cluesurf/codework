# Xu

Xu is a self-hosted ahead-of-time systems programming language with inferred ownership, disjoint struct field borrows, linear `@obligation` resource contracts, M:N micro-coroutines, and symbolic control-flow operators (`<<`, `>>`, `>>>`). Its compiler emits native machine code directly to Mach-O, ELF, PE32+, WASI, UEFI, and bare-metal microcontroller targets without an LLVM dependency or garbage collector.

## Implementation notes

- Upstream public repository: [xulang-org/xu](https://github.com/xulang-org/xu).
- Releases ship prebuilt setup binaries for Linux (x64, arm64, riscv64, loongarch64), macOS (arm64, x64), and Windows (arm64).
- The `01-hello-world` files stage the `@obligation` `BusLock` example from the upstream README and await live toolchain execution in `cluesurf/codework`.

## Trade-offs

- Custom multi-architecture backends eliminate LLVM dependencies and keep standalone binaries small while supporting freestanding hardware targets.
- Symbolic control-flow operators carry a steeper syntax adjustment than C-family keywords, and bespoke code generators must track backend optimization work independently.
