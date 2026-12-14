# Codex

Codex (hosted in the Cobblestone repository, unrelated to OpenAI Codex) is a self-hosting literate language compiled to bare-metal x86-64 with no underlying OS, libc, or garbage collector. It combines dependent equality types, linear resources, effect rows, bounded integers, `claim`/`proof`/`qed` blocks, and the `punctual` hard real-time execution-bound keyword, gated by byte-identical self-host rebuilds.

## Implementation notes

- Upstream public repository: [damiant3/Cobblestone](https://github.com/damiant3/Cobblestone).
- `01-hello-world` uses the literate `Chapter:` and `opening : [Console] Nothing` syntax shown on `agentlanguages.dev` across `code.cdx` and `test.cdx`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Self-sustaining bare-metal fixed-point compilation and compile-time instruction counting eliminate external runtime dependencies.
- The repository has no published license, and bare-metal execution requires its VM, QEMU, or one of its transpiler plugs.
