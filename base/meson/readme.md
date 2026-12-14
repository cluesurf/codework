# Meson

Meson is a non-Turing-complete build configuration language with Python-like syntax designed to construct deterministic build graphs and emit fast Ninja build files.

## Implementation notes

- Because Meson requires a single `meson.build` entry file per directory and disallows user-defined functions, `runCommand` concatenates `code.build` and `test.build` into `{buildDirectory}/src/meson.build` and evaluates them via `meson setup` with no C compiler required.
- Service manifests merge base dictionaries, `dev` and `prod` presets, and explicit overrides using Meson's dictionary `+` operator.
- Policy validation checks all four invariants across valid and invalid fixtures using `foreach` iteration and native `assert` statements.
- The 3-stage build DAG wires `custom_target` nodes (`compile`, `test`, and `package`) with explicit input and output edges alongside stage descriptors.

## Trade-offs

- Banning arbitrary recursion and user-defined functions keeps configure times fast and prevents hidden build-time side effects.
- Expressing reusable policy rules without functions requires inline `foreach` loops or subproject conventions.
