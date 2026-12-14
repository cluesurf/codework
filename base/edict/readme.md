# Edict

Edict is a TypeScript-implemented language with no lexer, parser, or textual surface syntax. Agents submit schema-validated JSON ASTs (`.edict.json`) through MCP tools, receive node-ID-keyed diagnostics and Z3 counterexamples, patch nodes surgically by ID, and execute compiled programs inside sandboxed WebAssembly with host-provided capability adapters.

## Implementation notes

- Upstream public repository: [Sowiedu/Edict](https://github.com/Sowiedu/Edict).
- `01-hello-world` supplies starter Edict JSON AST modules in `code.edict.json` and `test.edict.json` representing the greeting function and main entry point.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Node-ID addressing, automatic schema migrations, and zero-ambient-authority WebAssembly make programmatic agent edits deterministic and isolated.
- JSON ASTs are token-heavy to inspect and Z3 verification timeouts reject builds rather than degrading to runtime checks.
