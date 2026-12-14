# C# Deployment

Compilation strategies virtual machines targets and binary distribution.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Native AOT image compilation

- Feature slug: `native-aot-image-compilation`
- Support: built in

Compile managed virtual-machine applications ahead of time into instant-start binaries.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in

Compile source code ahead of time into standalone native machine-code executables.

## Profile guided optimization

- Feature slug: `profile-guided-optimization`
- Support: built in

Guide compiler inlining and branch layout using real production execution profiles.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in

Write and bootstrap the language compiler in the language itself.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.
