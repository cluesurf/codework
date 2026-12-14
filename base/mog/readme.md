# Mog

Mog is a Rust-implemented, statically typed embedded language created by Voltropy. Its full specification fits in roughly 3,200 tokens, flat operators require explicit parentheses whenever different or non-associative operators mix, every host capability must be declared via `requires` or `optional` against `.mogdecl` host headers, and compilation runs in-process to native shared libraries through `rqbe`, a safe-Rust port of QBE.

## Implementation notes

- Upstream public repository: [voltropy/mog](https://github.com/voltropy/mog).
- `01-hello-world` follows the upstream README's `fn main() { print(...); }` syntax with a pure `greeting()` function in `code.mog` and entry point in `test.mog`. Because Mog is embedded-first, live standalone execution depends on a host harness or CLI wrapper.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- A tiny spec, zero precedence rules, and fast in-process native compilation via `rqbe` suit embedded agent plugins well.
- Mog is not a standalone general-purpose language with a standard I/O library, and its host capability model has not undergone a security audit.
