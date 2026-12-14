# Aver

Aver is a Rust-implemented functional verification language where every function carries a `?` prose intent, an explicit `!` effect list, and a colocated `verify` block alongside first-class `decision` ADR blocks. Programs run on a bytecode VM, compile to Rust or standalone WebAssembly GC / wasip2, and export pure and Oracle-lifted effectful theorems to Lean 4 and Dafny.

## Implementation notes

- Upstream public repository: [jasisz/aver](https://github.com/jasisz/aver).
- `01-hello-world` follows the exact upstream `examples/core/hello.av` module, `?` intent, `verify`, and `! [Console.print]` syntax across `code.av` and `test.av`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Colocated intent, capability constraints in `aver.toml`, token-budgeted `aver context`, and Lean/Dafny export serve both human reviewers and agents.
- Omitting loops, closures, and `if`/`else` forces a strictly functional recursive style, and sampled `aver verify` cases differ in strength from full proof exports.
