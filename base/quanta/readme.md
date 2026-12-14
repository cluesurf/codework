# Quanta

Quanta is the post-quantum smart contract language of Quantova. Source files with the `.qs` extension pass through seven static checks covering name resolution, numeric bounds, linear asset use, signature authority, supply conservation, state write access, and sealed order declarations before lowering to QVM register bytecode containers.

## Implementation notes

- Upstream public repository: [Quantova/Quanta-Smart-Contract-language](https://github.com/Quantova/Quanta-Smart-Contract-language).
- `01-hello-world` adapts the upstream `examples/Bank.qs` smart contract because Quanta compiles `.qs` contracts into QVM container bytecode rather than standalone console executables.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Reentrancy, unchecked unbounded overflow, forged authorization, unauthorized minting, and dropped or double-spent linear assets fail at compile time instead of relying on runtime guards.
- Contracts target only the bespoke Quantova QVM without EVM compatibility, and the `sealed` annotation flags competitive front-running risk without yet encrypting mempool payloads.
