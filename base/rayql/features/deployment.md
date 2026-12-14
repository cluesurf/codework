# RayQL Deployment

Compilation strategies virtual machines targets and binary distribution.

## Single static binary distribution

- Feature slug: `single-static-binary-distribution`
- Support: built in

Ship a self-contained executable requiring no external runtime or shared libraries.

## Source to source transpilation

- Feature slug: `source-to-source-transpilation`
- Support: built in

Compile into another high-level target language such as JavaScript C or Rust.

## Native compilation

- Feature slug: `native-compilation`
- Support: unsupported

Compile source code ahead of time into standalone native machine-code executables.
