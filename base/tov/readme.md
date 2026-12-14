# Tov

Tov is a TypeScript-shaped compiled language built in Rust that lowers TypeScript and optional `.tov` source files to C linked with a lightweight C runtime. It aims to run existing TypeScript, Bun, and Node programs as small standalone native binaries while offering optional sized integers, exact decimals, `inout` parameters, and typed errors in `.tov` files.

## Implementation notes

- Upstream public repository: [richiemcilroy/Tov](https://github.com/richiemcilroy/Tov).
- The `01-hello-world` starter files derive directly from `examples/calc/expr.tov`, showcasing discriminated unions, `f64` numbers, and built-in `test` assertions.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Compiling directly to C yields low memory footprints and fast native startup while delegating npm compatibility to JavaScriptCore.
- At v0.1.0, Tov still omits dynamic `any` values, classes stored in variables or arrays, and Windows support, and traps on out-of-bounds array indexing.
