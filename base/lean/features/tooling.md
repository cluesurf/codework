# Lean 4 Tooling

Formatters language servers package managers testing and diagnostics.

## Built in package manager

- Feature slug: `package-manager`
- Support: built in

Ship dependency resolution manifests and registry publishing with the core toolchain.

## Incremental query compilation

- Feature slug: `incremental-query-compilation`
- Support: built in

Recompute only invalidated syntax and type queries after edits for rapid feedback.

## Integrated build system

- Feature slug: `integrated-build-system`
- Support: built in

Define build graphs targets and compilation steps directly inside the standard toolchain.

## Integrated profiler and tracer

- Feature slug: `integrated-profiler-and-tracer`
- Support: built in

Inspect CPU flamegraphs memory allocations and scheduler traces with standard tools.

## Language server protocol

- Feature slug: `language-server`
- Support: built in

Provide official IDE completion navigation refactoring and live diagnostics via LSP.

## Lockfile reproducible resolution

- Feature slug: `lockfile-reproducible-resolution`
- Support: built in

Pin exact transitive dependency versions and integrity hashes for deterministic builds.

## Workspace and monorepo manifests

- Feature slug: `workspace-and-monorepo-manifests`
- Support: built in

Coordinate multi-package repositories with shared lockfiles and cross-package builds.

## Built in documentation generator

- Feature slug: `built-in-documentation-generator`
- Support: library

Build searchable API reference sites directly from source documentation comments.

## Documentation tests

- Feature slug: `documentation-tests`
- Support: library

Extract and execute examples from documentation.

## Interactive REPL

- Feature slug: `interactive-repl`
- Support: library

Evaluate expressions and inspect live definitions interactively in a shell.

## Property based testing

- Feature slug: `property-based-testing`
- Support: library

Verify invariants across automatically generated and shrunk random inputs.

## Built in test blocks

- Feature slug: `built-in-test-blocks`
- Support: workaround

Declare tests directly alongside definitions with dedicated syntax.

## Official code formatter

- Feature slug: `formatter`
- Support: unsupported

Ship one canonical opinionated code formatter as part of the standard toolchain.
