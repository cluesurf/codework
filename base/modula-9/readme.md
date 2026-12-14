# Modula-9

Modula-9 (M9) is a self-hosted Wirth-lineage systems language that compiles to C11 and builds with `gcc` alone. It enforces exact-width numeric types, mandatory bounds and overflow checks that cannot be disabled, checked `RAISES` exception sets, pool/frame retention checking without lifetime annotations, and an alternate brace notation (`.m9f`).

## Implementation notes

- Upstream public repository: [atverm/m9c](https://github.com/atverm/m9c).
- `01-hello-world` splits a pure `Greeting` procedure into `code.m9` and a `MODULE Hello` program stub into `test.m9`.
- This is an emerging 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Always-on runtime safety checks, review pages (`m9c --review`), and C11 portability keep generated systems and scientific ports auditable.
- There is no package registry, no JSON diagnostic protocol, and no generic type polymorphism.
