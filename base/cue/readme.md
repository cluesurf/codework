# CUE

CUE is a statically typed constraint and configuration language based on graph unification. Types and values share one mathematical lattice, making composition associative, commutative, and idempotent.

## Implementation notes

- Evaluated via `cue export` unifying pure definitions in `code.cue` with verification checks in `test.cue` inside the same package.
- Multi-environment service manifests use lattice default markers (`*default | type`) so `dev` and `prod` presets narrow defaults cleanly while still permitting explicit overrides.
- Policy validation expresses invariants both as a closed `#ServicePolicy` schema (for direct unification of valid configurations) and as a structured `#EvaluatePolicy` definition so invalid fixtures are verified without halting export.
- The 3-stage build DAG constrains stage shapes and artifact links declaratively across `compile`, `test`, and `package`.

## Trade-offs

- Order-independent unification eliminates fragile override-ordering bugs common in inheritance-based templating languages.
- Because unification forbids mutating an already-concrete field, configurable fields must stay parameterized via defaults until final instantiation.
