# Nix expressions

Nix is a purely functional, lazily evaluated, dynamically typed configuration language designed for reproducible builds and declarative system configuration. Expressions evaluate attribute sets, lists, functions, and store derivations without side effects.

## Implementation notes

- Evaluated with `nix-instantiate --eval --strict --json` using only built-in Nix primitives (`builtins`) and zero external channel or flake network fetches.
- Each benchmark separates pure expression definitions in `code.nix` from strict `assert` verification in `test.nix`.
- Multi-environment service defaults and overrides compose through attribute set merge (`//`) with nested healthcheck merging.
- Policy validation and dependency DAG ordering run as pure functions over immutable attribute sets.

## Trade-offs

- Pure evaluation and explicit inputs give deterministic results across machines without hidden global state.
- Dynamic attribute sets lack static schema checking unless paired with a module system such as NixOS options or an external contract layer.
