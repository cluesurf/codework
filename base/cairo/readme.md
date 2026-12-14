# Cairo

Cairo is a statically typed, Rust-inspired provable programming language compiled to Sierra intermediate representation and Cairo Assembly (CASM) for STARK validity proofs on Starknet. Its native scalar type is a 252-bit prime field element (`felt252`), paired with linear ownership traits (`Copy`, `Drop`, `Destruct`), immutable memory semantics, and built-in Poseidon hashing.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) using Cairo 2 standard library modules (`core::dict::Felt252Dict`, `core::poseidon::poseidon_hash_span`) with zero third-party Scarb dependencies.
- Each benchmark isolates pure state logic in `code.cairo` and `#[test]` verification assertions in `test.cairo`.
- `02-token-ledger` uses `Felt252Dict<u128>` with checked subtraction and supply tracking. `03-merkle-verify` verifies fixed-depth Poseidon Merkle proofs. `04-escrow-state-machine` models explicit transitions with `Result<Escrow, felt252>`.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Cairo compiles deterministic STARK-provable computations without standard OS filesystems, IEEE-754 floats, or network sockets. Mutable maps require write-once `Felt252Dict` squashing rather than in-place hash mutation.
