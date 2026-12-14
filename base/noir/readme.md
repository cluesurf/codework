# Noir

Noir is a statically typed, Rust-syntax domain-specific language for writing zero-knowledge circuits compiled into Abstract Circuit Intermediate Representation (ACIR) for SNARK proving backends via `nargo`. Programs execute over native prime field elements (`Field`) and fixed-width unsigned integers with static loop bounds and deterministic constraint generation.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) using only Noir's built-in standard library (`std::hash::pedersen_hash`) with zero external packages.
- Each benchmark isolates pure circuit transitions and verifiers in `code.nr` and `#[test]` / `#[test(should_fail)]` assertions plus circuit entrypoints in `test.nr`.
- `02-token-ledger` models fixed-capacity balances with explicit underflow assertions and total-supply checks. `03-merkle-verify` verifies fixed-depth Pedersen Merkle proofs. `04-escrow-state-machine` constrains every state transition and terminal invariant.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Noir compiles arithmetic constraint systems with compile-time fixed array sizes rather than dynamic heap allocation, floating-point math, filesystems, or sockets. Dynamic data structures must be bounded statically to keep circuit size fixed.
