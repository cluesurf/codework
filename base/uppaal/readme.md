# UPPAAL

UPPAAL is a real-time verification environment for networks of timed automata augmented with bounded C-like integer variables and continuous real-valued clocks. Textual timed-automata models (`code.xta`) and Timed CTL queries (`test.q`) are verified symbolically using clock zones via `verifyta`.

## Implementation notes

- `01-nat-commutativity` defines an iterative unary `add_nat` function inside timed automaton `ArithChecker` in `code.xta` and checks bounded identity and commutativity invariants via TCTL queries in `test.q`.
- `02-sorted-insert` specifies `is_sorted`, `count_of`, and `insert_sorted` over fixed integer arrays inside `InsertModel` in `code.xta`, checked across boundary insertions in `test.q`.
- `03-state-machine-invariant` models Fischer's timed two-process mutual exclusion protocol with continuous clock bounds (`x <= K` and `x > K`) in `code.xta` and verifies `A[] not (P1.CS && P2.CS)` and deadlock freedom in `test.q`.

## Trade-offs

- Difference Bound Matrices decide exact real-time clock invariants and deadline properties across concurrent timed automata.
- Verification cost grows rapidly as the number of simultaneously active continuous clocks increases.
