# Bazel Starlark

Starlark is a deterministic, non-recursive Python-like configuration and build extension language used in Bazel, Buck2, and standalone configuration evaluators.

## Implementation notes

- Pure Starlark functions and definitions live in `code.bzl` and are loaded and checked with `fail(...)` assertions in `test.bzl`.
- Implementations avoid Python-only features such as `class`, `while`, `try/except`, and unbounded recursion so the code stays compatible across Bazel, Buck2, `starlark-rust`, and `starlark-go`.
- Multi-environment service manifests merge dictionaries cleanly across defaults, `dev` and `prod` presets, and caller overrides.
- The 3-stage build DAG resolves `compile -> test -> package` iteratively with a bounded Kahn-style pass to stay strictly terminating without recursion.

## Trade-offs

- Frozen shared globals, deterministic dictionary order, and absence of I/O make rule evaluation reproducible and safe to parallelize.
- Dynamic typing and lack of user-defined classes require discipline around dictionary shapes and explicit validation helpers.
