# Halide Deployment

Compilation strategies virtual machines targets and binary distribution.

## Built in cross compilation

- Feature slug: `built-in-cross-compilation`
- Support: built in

Target foreign operating systems and CPU architectures from one host toolchain.

## Multi target single codebase

- Feature slug: `multi-target-single-codebase`
- Support: built in

Compile one shared source tree cleanly to multiple distinct runtime ecosystems.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.
