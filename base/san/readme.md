# San

Provide a compact, readable educational scripting language built in Python with explicit mutability keywords, slicing, optional semicolons, and a bundled TUI editor. Distinguishes declaration (dec), immutable constants (const), and explicit reassignment (flux) under dynamic scoping while treating semicolons as ignored tokens.

## Implementation notes

- Upstream public repository: [anubhav-1207/san](https://github.com/anubhav-1207/san).
- San is a Python-implemented recursive-descent interpreter packaged with standalone binaries for Linux, macOS, Windows, and Termux.
- It uses `dec` for mutable declarations, `const` for constants, `flux` for reassignment, and dynamic scope across function calls.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Explicit `flux` mutations and ignored semicolons make syntax approachable for beginners.
- Dynamic scoping and tree-walking execution limit scalability for large modular programs.
