# JavaScript Deployment

Compilation strategies virtual machines targets and binary distribution.

## Just in time compilation

- Feature slug: `just-in-time-compilation`
- Support: built in

Compile hot execution paths dynamically to native machine code at runtime.

## WebAssembly compilation

- Feature slug: `webassembly-target`
- Support: built in

Compile modules directly to portable WebAssembly binaries for browsers and WASI.

## Native compilation

- Feature slug: `native-compilation`
- Support: workaround
- Reference: https://developer.mozilla.org/en-US/docs/Web/JavaScript

Compile source code ahead of time into standalone native machine-code executables.
