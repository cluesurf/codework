# Fid

Fid is a self-hosted systems programming language whose compiler, Fides, rebuilds itself to a byte-identical fixpoint and writes native Windows and Linux executables directly without LLVM, an assembler, or a C linker. It combines inferred borrow checking, `@linear` types, capability-gated module imports, resumable effect signatures (`!IO`, `!Net`, `!{}`), and 21 compiler-checked safety rules.

## Implementation notes

- Upstream public repository: [pledgeandgrow/fid](https://github.com/pledgeandgrow/fid).
- `fid run` interprets source directly, `fid emit` writes native Windows and Linux binaries directly, and `fid ccompile` compiles through C for macOS and additional targets.
- The `01-hello-world` files use the `hello.fd` program from the upstream README directly and await live toolchain verification in `cluesurf/codework`.

## Trade-offs

- Direct native emission and import capability grants give tight control over builds and side effects without external LLVM toolchains.
- Current releases are tagged `-unstable` prereleases, Windows installers are not yet code-signed, and non-Windows/Linux targets still rely on `fid ccompile`.
