# GitHub Actions workflows

GitHub Actions workflows are event-driven YAML CI and CD pipelines organized into jobs, step lists, expression contexts, and reusable `workflow_call` definitions.

## Implementation notes

- Pure workflow definitions live in `code.yaml`, checked offline by `test.sh` using `actionlint` and `yq` without contacting external runners.
- Multi-environment parameterization uses typed `workflow_call` inputs with default values and `dev` vs `prod` preset resolution inside the `resolve` job.
- Policy validation defines a reusable policy-gate workflow verifying port range, `prod` minimum replicas, non-root UID, and non-empty image tag.
- The 3-stage build DAG uses job `needs` edges (`compile -> test -> package`) paired with explicit `actions/upload-artifact` and `actions/download-artifact` paths.

## Trade-offs

- Declarative job graphs and built-in artifact handoffs fit repository CI pipelines cleanly.
- Expression syntax inside YAML strings limits static checking and requires external linters such as `actionlint` to catch typos before pushing.
