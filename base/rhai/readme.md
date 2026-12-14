# Rhai

Embed safe, sandboxed scripting directly inside Rust applications, WebAssembly modules, and no_std targets with tight interoperability for native Rust types and functions. Uses familiar JavaScript and Rust hybrid syntax over an AST walker or optional Grain bytecode VM that binds directly to clonable Rust structs, methods, and custom syntax extensions without an external runtime.

## Implementation notes

- Upstream public repository: [rhaiscript/rhai](https://github.com/rhaiscript/rhai).
- Rhai embeds directly in Rust crates with `no_std` and WebAssembly support, offering both an AST walker and the optional Grain bytecode VM.
- Host applications control execution limits, registered Rust types, and custom syntax extensions.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Tight Rust FFI, sandboxing limits, and zero external C dependencies make Rhai straightforward to embed.
- Dynamic dispatch and value cloning trade peak numeric throughput for host safety.
