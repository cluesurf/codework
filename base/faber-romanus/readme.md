# Faber Romanus

Faber Romanus is a statically typed compute language built in Rust for agent authoring and human reading. Type-first declarations, shape-checked tensor glyphs, and sealed locale keyword packs all lower into a single HIR targeting a reference MIR runner plus multiple native, language, and GPU backends.

## Implementation notes

- Upstream public repository: [faberlang/faber](https://github.com/faberlang/faber).
- `01-hello-world` uses the documented `import from "norma:console"` and `console.out ⇇` output syntax in `test.fab` with a pure greeting helper in `code.fab`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Locale-rendered HIR and rank-checked tensor operators unify cross-language readability with static shape safety.
- Version 1 permits breaking changes, several downstream code generators remain binary-only outside the open front end, and end-to-end device GPU inference is not yet shipped.
