# Infrastructure, Configuration, Policy, and Build Domain Pack

Applies to IaC, configuration, policy, CI, and build languages (`nix`, `hcl`, `terraform-hcl`, `cue`, `dhall`, `nickel`, `pkl`, `kcl`, `jsonnet`, `starlark`, `dockerfile`, `docker-compose`, `kubernetes-manifests`, `helm-templates`, `ansible`, `github-actions`, `gitlab-ci`, `make`, `cmake`, `meson`, `gradle-dsl`).

## Tasks
- `01-service-manifest`: Define a parameterized multi-environment web service (`dev` vs `prod` replicas, port, memory limit, healthcheck) using defaults and overrides.
- `02-policy-validation`: Enforce configuration invariants (valid TCP port `1..65535`, `prod` replicas `>= 2`, non-root container user, non-empty image tag) with valid and invalid test cases.
- `03-dependency-dag`: Express a deterministic 3-stage build/deploy DAG (`compile -> test -> package`) with explicit inputs and outputs.
