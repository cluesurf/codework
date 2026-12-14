# Rul

Rul is a 128-bit binary programming language (`.rl`) with a flat readable assembly representation (`.rls`) built for AI agents. Each 16-byte instruction carries an opcode, a CPU execution schedule hint, and versioned arena safety metadata, allowing a single forward verification pass before direct compilation to standalone Linux `x86_64` and `AArch64` ELF64 binaries without LLVM.

## Implementation notes

- Upstream public repository: [rul-lang/rul](https://github.com/rul-lang/rul).
- `code.rls` and `test.rls` contain the 7-node columnar SIMD pipeline from the upstream README (`src/main.rls`). Full project runs use `rul.toml` and arena input data files via `rul check`, `rul run`, and `rul trace`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Embedding SIMD scheduling, versioned arena leases, bounds proofs, and capability masks directly in fixed-width instructions yields microsecond verification and tiny native binaries.
- The representation is designed for agent emission rather than manual human authoring, relying on `rul decompile` and `rul trace` for inspection.
