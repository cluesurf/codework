# Solidity

Solidity is a statically typed, contract-oriented programming language compiled to Ethereum Virtual Machine (EVM) bytecode. Execution is single-threaded, deterministic, and gas-metered across persistent contract storage slots, 256-bit unsigned integer arithmetic with built-in overflow checks (since Solidity 0.8), and atomic transaction revert semantics.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) targeting Solidity `^0.8.24` with zero third-party dependencies.
- Each benchmark isolates the deployable contract in `code.sol` and self-contained verification tests in `test.sol` using `try`/`catch` revert checks and helper actor contracts rather than external test libraries.
- `02-token-ledger` uses custom errors and checked arithmetic for supply conservation. `03-merkle-verify` verifies fixed-depth `keccak256` Merkle proofs. `04-escrow-state-machine` enforces strict `Created -> Funded -> Released | Refunded` authorization and terminal invariants.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Solidity targets deterministic EVM transactions without filesystems, floating-point math, or outbound sockets. Storage reads and writes dominate gas cost compared to transient memory operations.
