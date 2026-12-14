# TypeScript Tooling

Formatters language servers package managers testing and diagnostics.

## Actionable fix it diagnostics

- Feature slug: `actionable-fix-it-diagnostics`
- Support: built in

Emit rich compiler error spans with machine-applicable source repair suggestions.

## Incremental query compilation

- Feature slug: `incremental-query-compilation`
- Support: built in

Recompute only invalidated syntax and type queries after edits for rapid feedback.

## Language server protocol

- Feature slug: `language-server`
- Support: built in
- Reference: https://www.typescriptlang.org/docs/

tsserver bundled with TypeScript.

## Lockfile reproducible resolution

- Feature slug: `lockfile-reproducible-resolution`
- Support: built in

Pin exact transitive dependency versions and integrity hashes for deterministic builds.

## Workspace and monorepo manifests

- Feature slug: `workspace-and-monorepo-manifests`
- Support: built in

Coordinate multi-package repositories with shared lockfiles and cross-package builds.

## Built in package manager

- Feature slug: `package-manager`
- Support: library
- Reference: https://www.typescriptlang.org/docs/

External package managers (pnpm, npm, bun, deno).

## Interactive REPL

- Feature slug: `interactive-repl`
- Support: library

Evaluate expressions and inspect live definitions interactively in a shell.

## Official code formatter

- Feature slug: `formatter`
- Support: library
- Reference: https://www.typescriptlang.org/docs/

Handled by Prettier or Biome in the ecosystem.
