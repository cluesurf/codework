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
- Reference: https://learn.microsoft.com/en-us/dotnet/csharp/

Compile source code ahead of time into standalone native machine-code executables.

## Profile guided optimization

- Feature slug: `profile-guided-optimization`
- Support: built in

Guide compiler inlining and branch layout using real production execution profiles.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.
