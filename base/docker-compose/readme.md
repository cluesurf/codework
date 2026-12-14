# Docker Compose

Docker Compose is a YAML specification for defining multi-container application topologies, shared networks, volumes, health checks, and service startup dependencies.

## Implementation notes

- Pure Compose Specification manifests live in `code.yaml` and are rendered and validated offline via `docker compose config --format json` inside `test.sh`.
- Multi-environment defaults and overrides use YAML extension anchors (`x-service-defaults`), Compose profiles (`dev` and `prod`), and `${VARIABLE:-default}` interpolation.
- Policy validation combines Compose required-variable expansion (`:?`) for mandatory image tags and non-root UIDs with harness checks on the rendered JSON.
- The 3-stage build DAG uses `depends_on` with `condition: service_completed_successfully` across `compile`, `test`, and `package`.

## Trade-offs

- Compose files describe local stacks and container relationships concisely in one file with native schema rendering.
- Because interpolation operates on strings rather than typed predicates, richer numeric and cross-field policies require external verification.
