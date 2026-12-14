# Cython Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Direct C header import

- Feature slug: `direct-c-header-import`
- Support: built in

Parse C headers directly inside the compiler without writing manual FFI bindings.

## Dynamic shared library export

- Feature slug: `dynamic-shared-library-export`
- Support: built in

Compile native modules as C-callable shared libraries for consumption by other hosts.

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: built in

Declare procedures supplied using an external calling convention.

## Top level statements

- Feature slug: `top-level-statements`
- Support: built in

Execute file level instructions without a user written entry function.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
