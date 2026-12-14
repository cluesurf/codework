# Entropia Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Direct C header import

- Feature slug: `direct-c-header-import`
- Support: built in

Parse C headers directly inside the compiler without writing manual FFI bindings.

## Calling convention selection

- Feature slug: `calling-convention-selection`
- Support: built in

Specify how arguments and results cross a binary boundary.

## Designated entry point

- Feature slug: `designated-entry-point`
- Support: built in

Begin ordinary executable programs at a named function.

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: built in

Declare procedures supplied using an external calling convention.

## Layout compatibility

- Feature slug: `layout-compatibility`
- Support: built in

Request a record layout compatible with a foreign ABI.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
