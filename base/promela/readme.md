# Promela

Promela (Process Meta Language) is a C-like concurrent modeling language for specifying asynchronous protocols, guarded nondeterministic transitions, and message-passing channels. Models are checked exhaustively for safety assertions and deadlocks using Spin (`spin -run -safety`).

## Implementation notes

- `01-nat-commutativity` defines iterative unary addition via `inline add_nat` in `code.pml` and asserts commutativity and right identity over `0..8` inside `init` in `test.pml`.
- `02-sorted-insert` specifies `is_sorted`, `count_of`, and `sorted_insert` macros over fixed-size integer arrays in `code.pml` and verifies ordering and multiset preservation across boundary inputs in `test.pml`.
- `03-state-machine-invariant` models Peterson's two-process mutual exclusion protocol with `proctype worker` in `code.pml` and runs both workers alongside an invariant assertion monitor in `test.pml`.

## Trade-offs

- Familiar C-like control flow and guarded statements model real asynchronous concurrency bugs concisely.
- Absence of recursion, dynamic heap allocation, and user-defined functions requires `inline` macros and bounded arrays.
