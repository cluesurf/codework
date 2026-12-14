# Separan

Separan is a structured language with Python and C implementations whose syntax requires every logic block (`SEP:name` / `END_SEP:name`) and control-flow closer (`endif:label`) to match its opening label. Companion structural tooling derives hierarchical AST identities and SHA-256 fingerprints to verify that AI edits stay inside approved scopes.

## Implementation notes

- Upstream public repository: [mocchii2/Separan](https://github.com/mocchii2/Separan).
- `01-hello-world` places a labeled `SEP:greeting` block in `code.sep` and a runnable `SEP:main` printing `Hello, world!` in `test.sep`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Named block closers and AST-scoped diff verification reduce accidental out-of-scope edits during automated refactoring.
- Scope checks do not replace static type checking or behavioral verification, and structural workflow tooling remains in preview.
