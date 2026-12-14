# Entropia

Entropia is a compiled low-level language written in Rust that targets Windows position-independent x86-64 shellcode and Cobalt Strike Beacon Object Files (BOFs). It reads Windows SDK C headers directly via `use_c`, embeds x86-64 inline assembly with frame-slot bindings, and ships compiler-integrated OPSEC transformation flags.

## Implementation notes

- Upstream public repository: [entropykit/entropia](https://github.com/entropykit/entropia).
- The workspace builds three binaries (`entc`, `bof-runner`, and `entc-debug`). The `01-hello-world` files use the upstream README BOF and shellcode hello examples.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Replacing multi-tool C compiler, linker, and shellcode post-processing pipelines with one compiler lets inline assembly, Win32 header imports, and build flags compose cleanly.
- Entropia targets Windows x86-64 security artifacts exclusively with manual pointer management and remains an experimental v0.1 release.
