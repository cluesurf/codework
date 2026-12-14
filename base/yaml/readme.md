# YAML

YAML 1.2 is an indentation-driven data serialization language that is a strict superset of JSON. It supports block and flow collections, comments, explicit null scalars, anchors, and aliases for sharing repeated structures across a document.

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` in `code.yaml` and defines verification assertions plus an error-case fixture sharing machine metadata via YAML anchors in `test.yaml`.
- `02-roundtrip-contract` defines a YAML 1.2 schema contract in `code.yaml` and conformance test vectors in `test.yaml`, including checks that guard against YAML 1.1 implicit boolean coercion (`yes`/`no`/`on`/`off`).

## Trade-offs

- Low punctuation noise and native comments improve readability for configuration and manifests, while a large grammar and version differences between YAML 1.1 and YAML 1.2 create subtle parsing hazards when unquoted scalars are left unconstrained.
