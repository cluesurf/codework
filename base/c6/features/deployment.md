# c6 Deployment

Compilation strategies virtual machines targets and binary distribution.

## Freestanding bare metal mode

- Feature slug: `freestanding-bare-metal-mode`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Compile without an operating system allocator or standard library runtime.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Compile source code ahead of time into standalone native machine-code executables.

## Self hosting compiler

- Feature slug: `self-hosting-compiler`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Write and bootstrap the language compiler in the language itself.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in
- Reference: https://github.com/c6lang/c6#readme

Compile into another high-level target language such as JavaScript C or Rust.
