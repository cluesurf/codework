# Vyper

Vyper is a statically typed, Pythonic smart contract programming language compiled directly to Ethereum Virtual Machine (EVM) bytecode. It enforces bounded loop iteration, built-in integer overflow protection, and explicit external state mutability while intentionally omitting class inheritance, recursive calls, and inline assembly to simplify security auditing.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) targeting Vyper `^0.4.0`.
- Each benchmark isolates the deployable EVM contract in `code.vy` and exercises it through `titanoboa` and `pytest` in `test.py`.
- `02-token-ledger` uses `HashMap[address, uint256]` and checked arithmetic with strict total-supply conservation. `03-merkle-verify` verifies fixed-depth `keccak256` Merkle proofs over `DynArray[bytes32, 32]`. `04-escrow-state-machine` enforces `Created`, `Funded`, `Released`, and `Refunded` state transitions and caller authorization invariants.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Vyper executes inside gas-metered EVM transactions without filesystems, floating-point math, or outbound sockets. Deliberate removal of inheritance and dynamic unbounded loops increases explicit code length in exchange for predictable static gas analysis.
