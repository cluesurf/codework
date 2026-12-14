# Compact

Write Midnight Network smart contracts in TypeScript-shaped syntax that compile simultaneously into on-chain ledger updates, zero-knowledge circuits, and TypeScript client bindings. Separates public ledger state, proven circuit functions, and local TypeScript witness callbacks while enforcing information-flow privacy at compile time via mandatory disclose() calls.

## Implementation notes

- Upstream public repository: [LFDT-Minokawa/compact](https://github.com/LFDT-Minokawa/compact).
- Compact is hosted under the Linux Foundation Decentralized Trust (LFDT-Minokawa) with a Chez Scheme compiler (`compactc`) targeting Midnight Network ZK circuits and TypeScript bindings.
- Witness-derived values cannot reach the public `ledger` without an explicit `disclose(...)` call checked at compile time.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Static information-flow tracking prevents accidental leakage of private witness inputs onto public ledger state.
- Zero-knowledge proving constrains circuits to statically bounded loops, finite fields, and bounded unsigned integers.
