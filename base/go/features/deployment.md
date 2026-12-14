# Go Deployment

Compilation strategies virtual machines targets and binary distribution.

## Built in cross compilation

- Feature slug: `built-in-cross-compilation`
- Support: built in

Target foreign operating systems and CPU architectures from one host toolchain.

## Native compilation

- Feature slug: `native-compilation`
- Support: built in
- Reference: https://go.dev/doc/

Fast standalone native binaries.

## Profile guided optimization

- Feature slug: `profile-guided-optimization`
- Support: built in

Guide compiler inlining and branch layout using real production execution profiles.

## Reproducible deterministic binaries

- Feature slug: `reproducible-deterministic-binaries`
- Support: built in

Produce bit-for-bit identical output artifacts from identical source inputs.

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
- Reference: https://go.dev/doc/

First-class GOOS=js and GOOS=wasip1 WebAssembly targets.
