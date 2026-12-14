# Jacquard

Jacquard is an OCaml-implemented functional language with inferred algebraic effect rows, multi-shot deep handlers, canonical content-addressed definitions, and C-backed native compilation. The inferred effect row of a program serves as its runtime authority manifest, and handlers can swap execution between snapshots, recorded traces, and finite discrete probability models.

## Implementation notes

- Upstream public repository: [FriendMachine/jacquard-lang](https://github.com/FriendMachine/jacquard-lang).
- `01-hello-world` separates a pure `greeting` binding in `code.jac` from the entry expression in `test.jac`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Canonical hashing and semantic diffs let reviewers verify exact authority changes independently of formatting or renaming.
- Jacquard is explicitly a research prototype with coarse world grants, bounded exact enumeration, and external services delegated to a separate host protocol.
