# Truss

Truss is a contract-oriented systems language designed around AI-authored code and human-audited specifications. Packages expose contracts with preconditions, postconditions, termination clauses, and effect frames, while providers ship replayable `package.proof` certificates verified offline by the compiler without an external SMT solver.

## Implementation notes

- Upstream public repository: [finiteloop/truss](https://github.com/finiteloop/truss).
- Truss organizes programs as package directories with `package.truss` manifests and contract/provider modules. The `01-hello-world` files provide a starter contract and provider stub in `code.truss` and entry stub in `test.truss`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Offline certificate replay lets callers verify against contracts without repeating proof search across dependency trees.
- The author presents Truss as an early prototype with physical amd64 hardware qualification and broader ecosystem tooling still open.
