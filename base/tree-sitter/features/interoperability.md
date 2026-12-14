# Tree-sitter grammar Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Stable native ABI

- Feature slug: `stable-native-abi`
- Support: built in

Guarantee binary compatibility across compiler versions and dynamically linked libraries.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
