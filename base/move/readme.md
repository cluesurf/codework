# Move

Move is a statically typed, bytecode-verified smart-contract programming language built around linear resource semantics and explicit type abilities (`copy`, `drop`, `store`, `key`). Values without `copy` or `drop` cannot be duplicated or silently discarded, enforcing asset conservation and state-machine invariants at bytecode verification time before execution.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) using only standard Move modules (`std::vector`, `std::hash::sha2_256`) with zero chain-specific framework dependencies.
- Each benchmark isolates module logic in `code.move` and `#[test]` / `#[expected_failure]` unit tests in `test.move`.
- `02-token-ledger` enforces abort codes on unauthorized minting and balance underflow. `03-merkle-verify` verifies depth-4 SHA-256 Merkle proofs. `04-escrow-state-machine` models `Escrow` without the `copy` ability so transitions consume and update a unique resource.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Move executes inside a deterministic, gas-metered bytecode VM without floating-point arithmetic, OS file access, or network sockets. Standard Move also lacks built-in hash maps outside chain-specific table extensions.
