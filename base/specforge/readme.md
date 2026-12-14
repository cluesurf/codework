# SpecForge

SpecForge is a deterministic specification DSL (`.spec`) compiled by a Rust binary into a typed, checked graph of organizational entities, links, invariants, and test obligations. Its five-keyword base grammar delegates domain vocabularies and validation rules to versioned WebAssembly extensions exposed over CLI, LSP, and MCP.

## Implementation notes

- Upstream public repository: [leaderiop/SpecForge](https://github.com/leaderiop/SpecForge).
- `code.spec` and `test.spec` are split from `integrations/vscode/test/fixtures/sample-project/spec/hello.spec` without duplicate entity names, covering `spec`, `type`, `behavior`, `verify`, and `event` declarations for `@specforge/software`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Compiling specifications deterministically without an embedded LLM gives repeatable pass/fail verdicts and links requirements directly to automated tests and optional SMT proofs.
- SpecForge verifies structure and traceability rather than compiling executable programs, and every domain vocabulary requires installing or authoring a WebAssembly extension.
