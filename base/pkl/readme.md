# Pkl

Pkl is a statically typed, embeddable configuration language built around classes, type constraints, and hierarchical object amendment inside a sandboxed evaluator.

## Implementation notes

- Evaluated via `pkl eval -f json` using only built-in Pkl classes, listings, mappings, and constraint predicates.
- Service manifests define typed `Healthcheck` and `ServiceManifest` classes amended for `dev`, `prod`, and custom override instances.
- Policy validation combines inline property type constraints on `ServicePolicy` with a pure `validateService` function so both valid instantiations and invalid test cases are checked in `test.pkl`.
- The 3-stage build DAG models typed `Stage` objects referencing upstream stage outputs directly.

## Trade-offs

- Inline type constraints and object amendment keep hierarchical overrides concise with strong editor diagnostics.
- Standalone evaluation depends on the Pkl runtime binary or JVM-backed evaluator unless embedded through native bindings.
