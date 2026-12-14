# Zig Interoperability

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

## Dynamic shared library export

- Feature slug: `dynamic-shared-library-export`
- Support: built in

Compile native modules as C-callable shared libraries for consumption by other hosts.

## Embedded files

- Feature slug: `embedded-files`
- Support: built in

Include external file contents as compile time data.

## External symbol naming

- Feature slug: `external-symbol-naming`
- Support: built in

Choose a binary symbol independently of a source identifier.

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
