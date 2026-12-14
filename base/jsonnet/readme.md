# Jsonnet

Jsonnet is a purely functional data templating language extending JSON with lexical bindings, functions, object inheritance, and late-bound `self` and `super` references.

## Implementation notes

- Reusable templates and functions live in `code.libsonnet`, imported by `test.jsonnet` and evaluated with `jsonnet` using only `std`.
- Service defaults and environment presets compose through `+` object inheritance and `+:` deep field merging for nested `healthcheck` settings.
- Policy validation runs pure predicates over service records and returns structured violation lists verified with `std.assertEqual`.
- The 3-stage build DAG uses late-bound `self` references to wire `compile`, `test`, and `package` artifact outputs directly into downstream inputs.

## Trade-offs

- Object mixins and late-bound fields remove structural YAML and JSON duplication cleanly.
- Evaluation is dynamically typed, so malformed field names or types are caught only by explicit assertions or external validators.
