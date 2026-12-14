# Intel assembly syntax Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Calling convention selection

- Feature slug: `calling-convention-selection`
- Support: built in

Specify how arguments and results cross a binary boundary.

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

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
