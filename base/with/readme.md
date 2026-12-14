# With

With is a self-hosted, LLVM-native systems language with indentation scoping, persistent single ownership, ephemeral non-stored borrows without lifetime annotations, scoped `with ... as mut` mutation blocks, `c_import` for direct C header interop, and automatic `AGENTS.md` / `CLAUDE.md` generation via `with init`.

## Implementation notes

- Upstream public repository: [withlang-dev/with](https://github.com/withlang-dev/with).
- `01-hello-world` puts a pure `greeting() -> String` function in `code.with` and `fn main:` calling `print` in `test.with`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Removing lifetime annotations while checking ownership and memory leaks makes systems code cleaner for both humans and coding agents.
- Stored references in long-lived structs are disallowed in favor of handles, and the versioned language specification still leads the compiler in several areas.
