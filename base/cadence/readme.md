# Cadence

Cadence is a statically typed, resource-oriented smart contract programming language built for the Flow blockchain. Linear resource types guarantee that digital assets cannot be copied or implicitly discarded, and functions can attach executable `pre` and `post` conditions directly to contract methods.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) using Cadence 1.0 syntax (`access(all)` entitlements and `Test` blockchain emulator checks).
- Each benchmark isolates the deployable contract in `code.cdc` and runs deterministic contract verification through the built-in Flow `Test` framework in `test.cdc`.
- `02-token-ledger` uses `pre` and `post` invariants to enforce supply conservation and non-negative balances. `03-merkle-verify` computes SHA3-256 hash pairs via `HashAlgorithm.SHA3_256`. `04-escrow-state-machine` models explicit `Created`, `Funded`, `Released`, and `Refunded` enum states with caller authorization guards.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Cadence runs inside the deterministic Flow execution environment without local filesystems, floating-point math pipelines, or outbound network sockets. Explicit resource movement (`<-`) prevents accidental asset duplication while requiring unfamiliar ownership patterns compared to map-based EVM ledgers.
