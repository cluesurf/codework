# Lua Deployment

Compilation strategies virtual machines targets and binary distribution.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://www.lua.org/docs.html

Compile source code ahead of time into standalone native machine-code executables.
