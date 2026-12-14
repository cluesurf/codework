# Wap

Wap is a self-hosted data and programming language by Pannous that compiles unified markup, configuration, and typed code straight into WebAssembly GC structs and arrays.

## Implementation notes

- Upstream public repository: [pannous/wap](https://github.com/pannous/wap) and browser playground [warp.pannous.com](https://warp.pannous.com/).
- Self-hosted compiler compiles itself into `wap.wasm`, runs natively via Wasmtime or in a Web Worker, and includes a proof kernel with Lean adapters.
- Compiler is licensed under GNU AGPL-3.0 while the runtime crate is MIT.

## Trade-offs

- Emits compact Wasm GC objects without linear-memory boilerplate or JavaScript glue.
- Fast-moving experimental specification with AGPL-3.0 compiler licensing.
