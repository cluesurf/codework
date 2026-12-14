# Motoko

Motoko is a statically typed, actor-oriented smart contract language compiled to WebAssembly canisters for the Internet Computer. It provides structural subtyping, arbitrary-precision natural numbers (`Nat`), orthogonal persistence across upgrades, and typed asynchronous message passing between isolated actors.

## Implementation notes

- Implements all four Smart Contract and Zero-Knowledge domain pack benchmarks (`01-hello-state`, `02-token-ledger`, `03-merkle-verify`, `04-escrow-state-machine`) with pure Motoko modules and classes in `code.mo` and executable verification harnesses in `test.mo` run via `moc -r`.
- `02-token-ledger` uses `Nat` balances and explicit `Result` returns (`#ok` and `#err`) to guarantee non-negative balances and total-supply conservation without integer overflow.
- `03-merkle-verify` implements a deterministic 64-bit keyed mixing hash chain and fixed-depth Merkle inclusion proof verifier without external packages. `04-escrow-state-machine` models explicit `#Created`, `#Funded`, `#Released`, and `#Refunded` variants with caller authorization checks.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Motoko targets deterministic Internet Computer canisters without POSIX filesystems, raw sockets, or OS threads. Built-in arbitrary-precision `Nat` arithmetic eliminates overflow hazards at the cost of extra runtime allocation compared to fixed-width machine integers.
