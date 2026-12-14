# Mog Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Dynamic shared library export

- Feature slug: `dynamic-shared-library-export`
- Support: built in

Compile native modules as C-callable shared libraries for consumption by other hosts.

## Embeddable scripting runtime

- Feature slug: `embeddable-scripting-runtime`
- Support: built in

Embed the language interpreter directly inside a host application with a small C API.

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: built in

Declare procedures supplied using an external calling convention.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
