# KCL

KCL is a constraint-based configuration and policy language combining schema inheritance, inline `check` blocks, and deterministic configuration merging for cloud-native manifests.

## Implementation notes

- Evaluated via `kcl run` with relative module imports (`import .code`) and built-in `assert` verification in `test.k`.
- Multi-environment service manifests use `Healthcheck` and `ServiceManifest` schemas with `dev` and `prod` presets plus attribute override merging.
- Policy validation defines both a strict `ServicePolicy` schema using inline `check:` predicates and a pure `validateService` lambda so valid and invalid cases are verified in one run.
- The 3-stage build DAG models typed `Stage` schemas wired across `compile`, `test`, and `package`.

## Trade-offs

- Inline `check:` rules keep schema structure and policy invariants side by side in concise Python-like syntax.
- Dedicated compiler tooling adds an extra build step when integrating into pipelines built around plain YAML templates.
