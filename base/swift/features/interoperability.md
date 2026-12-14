# Swift Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Automatic bridging

- Feature slug: `automatic-bridging`
- Support: built in

Import foreign declarations into native type and method conventions.

## Direct C header import

- Feature slug: `direct-c-header-import`
- Support: built in

Parse C headers directly inside the compiler without writing manual FFI bindings.

## Dynamic shared library export

- Feature slug: `dynamic-shared-library-export`
- Support: built in

Compile native modules as C-callable shared libraries for consumption by other hosts.

## External symbol naming

- Feature slug: `external-symbol-naming`
- Support: built in

Choose a binary symbol independently of a source identifier.

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: built in

Declare procedures supplied using an external calling convention.

## Stable native ABI

- Feature slug: `stable-native-abi`
- Support: built in

Guarantee binary compatibility across compiler versions and dynamically linked libraries.

## Top level statements

- Feature slug: `top-level-statements`
- Support: built in

Execute file level instructions without a user written entry function.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
