# C Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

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

## Layout compatibility

- Feature slug: `layout-compatibility`
- Support: built in

Request a record layout compatible with a foreign ABI.

## Stable native ABI

- Feature slug: `stable-native-abi`
- Support: built in

Guarantee binary compatibility across compiler versions and dynamically linked libraries.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.

## Calling convention selection

- Feature slug: `calling-convention-selection`
- Support: workaround

Specify how arguments and results cross a binary boundary.
