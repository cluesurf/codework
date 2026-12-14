# Vanta

Vanta is a zero-dependency Go-built programming language combining Python-like comprehensions, pipes, and gradual type inference with borrow checking, arenas, `requires`/`ensures` contracts, fibers, `par for` parallel loops, and four execution backends: a tree-walk interpreter, a bytecode VM, a Go native backend, and a zero-GC Clang/LLVM `-O3` AOT backend.

## Implementation notes

- Upstream public repository: [vantamaxx/vanta](https://github.com/vantamaxx/vanta).
- `01-hello-world` stages the upstream README tour in `code.vt` and the upstream `examples/hello.vt` tour in `test.vt`, built with `vanta build --opt {source} -o {artifact}`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- One self-contained binary bundles LSP, debugger, profiler, formatter, test runner, package registry, WebAssembly, C-ABI, and LLVM `-O3` native output.
- Gradual typing leaves unannotated paths partly deferred, and contract obligations that the static verifier cannot prove or refute remain runtime checks unless turned into `--strict` compile errors where provably false.
