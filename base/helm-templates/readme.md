# Helm templates

Helm templates extend Go `text/template` with Sprig helper functions to parameterize and render multi-resource Kubernetes YAML charts from structured values files.

## Implementation notes

- Pure chart template logic lives in `code.yaml`, while `test.sh` stages a minimal local `Chart.yaml` in `{buildDirectory}` and invokes `helm template` offline.
- Multi-environment parameterization merges shared defaults, `dev` and `prod` presets, and `.Values` overrides using Sprig `dict` and `merge`.
- Policy validation uses Helm's native `fail` function to reject out-of-range TCP ports, low `prod` replica counts, root container users, and empty image tags during rendering.
- The 3-stage build DAG generates ordered `batch/v1` `Job` manifests with explicit `helm.sh/hook-weight` annotations and input/output artifact paths.

## Trade-offs

- Broad Kubernetes chart compatibility and inline `fail` guards make validation immediate during `helm template`.
- Text-level interpolation inside indentation-sensitive YAML can break structure on whitespace mistakes and provides no static schema checking without an accompanying JSON Schema file.
