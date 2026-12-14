# RAISE

RAISE (Rigorous Approach to Industrial Software Engineering) uses the RAISE Specification Language (RSL, `.rsl`) to unite applicative, algebraic, imperative, and CSP-style concurrent specifications inside a single typed module system. Specifications are typechecked and translated to confidence conditions, SML, or PVS using `rsltc`.

## Implementation notes

- `01-nat-commutativity` defines algebraic unary natural numbers `UNat` and recursive `add` in `scheme code` (`code.rsl`) and states right-identity and commutativity axioms alongside `test_case` checks in `test.rsl`.
- `02-sorted-insert` specifies `is_sorted`, `count_of`, and `insert_sorted` with preconditions over integer lists (`Int*`) in `code.rsl`, verified by axioms and `test_case` assertions in `test.rsl`.
- `03-state-machine-invariant` uses RSL imperative state variables and `read`/`write` operations to model Peterson's two-process mutual exclusion protocol in `code.rsl`, checked via safety axioms and transition tests in `test.rsl`.

## Trade-offs

- Multi-paradigm expressiveness lets one specification evolve from abstract axioms to stateful imperative modules in the same language.
- Language breadth increases specification complexity, and the modern tool ecosystem around `rsltc` is smaller than mainstream provers.
