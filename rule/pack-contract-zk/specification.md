# Smart Contract and Zero-Knowledge Domain Pack

Applies to smart-contract and zero-knowledge circuit languages (`solidity`, `move`, `cairo`, `noir`).

## Tasks
- `01-hello-state`: Initialize and return a deterministic greeting or constant state value.
- `02-token-ledger`: Deterministic balance ledger supporting `mint`, `transfer` (rejecting underflow/insufficient balance), and `balance_of`.
- `03-merkle-verify`: Verify a fixed-depth Merkle inclusion proof (or Poseidon/Keccak/SHA-256 hash chain) against a root hash.
- `04-escrow-state-machine`: Finite state machine (`Created -> Funded -> Released | Refunded`) enforcing caller authorization and terminal state invariants.
