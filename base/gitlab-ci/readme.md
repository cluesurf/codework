# GitLab CI

GitLab CI is a stage-and-DAG YAML pipeline language supporting hidden job templates, `extends` inheritance, variable overrides, rule guards, and explicit artifact passing across runners.

## Implementation notes

- Pure `.gitlab-ci.yml` definitions live in `code.yaml` and are validated offline by `test.sh` via `yq` and POSIX shell execution of the policy script.
- Multi-environment service configuration uses a hidden `.service_defaults` template extended by `deploy_dev`, `deploy_prod`, and `deploy_prod_canary` with explicit `variables` overrides.
- Policy validation encodes all four invariants inside a `validate_policy` job script exercised across valid and invalid inputs.
- The 3-stage build DAG combines `stages: [compile, test, package]` with explicit `needs:` edges and `artifacts: paths:` declarations.

## Trade-offs

- Built-in template inheritance (`extends`) and explicit `needs` DAG edges express multi-stage pipelines cleanly in one file.
- All pipeline variables are untyped strings, so numeric range checks and complex policy predicates rely on shell scripts inside job bodies.
