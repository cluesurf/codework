# Nickel

Nickel is a gradually typed, lazily evaluated configuration language combining Nix-style record merging with higher-order runtime contracts and priority-aware defaults.

## Implementation notes

- Evaluated via `nickel export` using only Nickel's built-in `std` library.
- Service manifests layer `default` base values, `priority -10` environment presets (`dev` and `prod`), and unannotated overrides through record merge (`&`).
- Policy validation defines reusable Nickel contracts (`Port`, `NonRootUid`, `NonEmptyTag`, `ServiceContract`) alongside a pure `validate_service` predicate so valid cases pass contracts directly and invalid cases are verified in `test.ncl`.
- The 3-stage build DAG merges explicit stage definitions and resolves a deterministic topological order across `compile`, `test`, and `package`.

## Trade-offs

- Priority annotations and composable contracts provide gradual adoption from untyped maps to strict schemas with pinpoint blame reporting.
- Lazy contract evaluation checks fields on demand unless exported or forced eagerly.
