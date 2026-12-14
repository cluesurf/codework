# Fennel Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Embeddable scripting runtime

- Feature slug: `embeddable-scripting-runtime`
- Support: built in

Embed the language interpreter directly inside a host application with a small C API.

## Shebang convention

- Feature slug: `shebang-convention`
- Support: built in

Select an interpreter through a leading script line on supporting hosts.

## Top level statements

- Feature slug: `top-level-statements`
- Support: built in

Execute file level instructions without a user written entry function.

## Zero overhead FFI

- Feature slug: `zero-overhead-ffi`
- Support: built in

Invoke native C functions directly without marshaling wrappers or runtime locks.
