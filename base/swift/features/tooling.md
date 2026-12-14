# Swift Tooling

Formatters language servers package managers testing and diagnostics.

## Caller location tracking

- Feature slug: `caller-location-tracking`
- Support: built in

Propagate a caller location through marked functions.

## Compatibility editions

- Feature slug: `compatibility-editions`
- Support: built in

Evolve syntax cleanly across opted-in epochs while interoperating with older packages.

## Actionable fix it diagnostics

- Feature slug: `actionable-fix-it-diagnostics`
- Support: built in

Emit rich compiler error spans with machine-applicable source repair suggestions.

## Built in documentation generator

- Feature slug: `built-in-documentation-generator`
- Support: built in

Build searchable API reference sites directly from source documentation comments.

## Built in package manager

- Feature slug: `package-manager`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

Swift Package Manager (Package.swift) shipped with toolchain.

## Coverage instrumentation

- Feature slug: `coverage-instrumentation`
- Support: built in

Record line branch or region execution coverage directly from compiler flags.

## Incremental query compilation

- Feature slug: `incremental-query-compilation`
- Support: built in

Recompute only invalidated syntax and type queries after edits for rapid feedback.

## Integrated build system

- Feature slug: `integrated-build-system`
- Support: built in

Define build graphs targets and compilation steps directly inside the standard toolchain.

## Interactive REPL

- Feature slug: `interactive-repl`
- Support: built in

Evaluate expressions and inspect live definitions interactively in a shell.

## Language server protocol

- Feature slug: `language-server`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

sourcekit-lsp bundled in toolchain.

## Lockfile reproducible resolution

- Feature slug: `lockfile-reproducible-resolution`
- Support: built in

Pin exact transitive dependency versions and integrity hashes for deterministic builds.

## Official code formatter

- Feature slug: `formatter`
- Support: built in
- Reference: https://docs.swift.org/swift-book/

swift-format bundled with Swift 6.

## Source location macros

- Feature slug: `source-location-macros`
- Support: built in

Expand to the current source file line or column.

## Workspace and monorepo manifests

- Feature slug: `workspace-and-monorepo-manifests`
- Support: built in

Coordinate multi-package repositories with shared lockfiles and cross-package builds.

## Built in test blocks

- Feature slug: `built-in-test-blocks`
- Support: library

Declare tests directly alongside definitions with dedicated syntax.
