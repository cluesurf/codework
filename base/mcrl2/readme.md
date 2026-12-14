# mCRL2

mCRL2 is a formal specification language and analysis toolset uniting ACP-style multi-action process algebra with equational abstract data types and modal mu-calculus verification. Models (`code.mcrl2`) are linearized with `mcrl22lps`, combined with mu-calculus formulas (`test.mcf`) via `lps2pbes`, and decided using `pbessolve`.

## Implementation notes

- `01-nat-commutativity` defines a unary Peano sort `UNat` and equational `add` in `code.mcrl2` with a bounded checker process verified by the mu-calculus formula `[true* . bad] false && <true* . ok> true` in `test.mcf`.
- `02-sorted-insert` specifies equational `isSorted`, `countOf`, and `insertSorted` over `List(Nat)` in `code.mcrl2` and verifies ordering and multiset preservation in `test.mcf`.
- `03-state-machine-invariant` models two workers synchronizing with a lock process over `enter` and `exit` actions in `code.mcrl2` and verifies mutual exclusion and deadlock freedom in modal mu-calculus in `test.mcf`.

## Trade-offs

- Modal mu-calculus and parameterized boolean equation systems express safety, liveness, and data-dependent temporal properties uniformly.
- Linearizing recursive data-rich processes can require manual specification structuring to keep state-space generation tractable.
