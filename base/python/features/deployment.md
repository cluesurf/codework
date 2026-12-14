# Python Deployment

Compilation strategies virtual machines targets and binary distribution.

## Bytecode virtual machine

- Feature slug: `bytecode-virtual-machine`
- Support: built in

Execute portable instruction bytecode inside a managed runtime engine.

## Source interpretation

- Feature slug: `source-interpretation`
- Support: built in

Execute scripts directly from source text or syntax trees without an explicit build step.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: library
- Reference: https://docs.python.org/3/

Runs in browser via Pyodide or WASI builds of CPython.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: workaround

Compile hot execution paths dynamically to native machine code at runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported
- Reference: https://docs.python.org/3/

Bytecode interpreter by default.
