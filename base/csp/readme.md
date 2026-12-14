# CSP

CSP (Communicating Sequential Processes, written in machine-readable CSPM) is a formal process algebra for modeling concurrent synchronization via named channel events. Implementations are verified against trace, failures, and failures-divergences refinement specifications using FDR4 (`refines`).

## Implementation notes

- `01-nat-commutativity` defines recursive unary addition `add` and a checking process `CHECK_ARITH` in `code.csp`, verified via trace refinement against `STOP` after hiding `ok` in `test.csp`.
- `02-sorted-insert` specifies functional sequence helpers `isSorted`, `countOf`, and `insertSorted` with an exhaustive checker process in `code.csp`, verified by trace refinement and deadlock checks in `test.csp`.
- `03-state-machine-invariant` synchronizes two worker processes with a binary lock over `enter` and `exit` events in `code.csp` and checks trace refinement against `MUTEX_SPEC` plus deadlock and divergence freedom in `test.csp`.

## Trade-offs

- Compositional refinement checks verify concurrency protocols, deadlock freedom, and livelock freedom cleanly across parallel components.
- Large data domains expand finite event alphabets rapidly and require tight domain bounds during explicit exploration.
