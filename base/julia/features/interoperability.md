# Julia Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Object finalizers

- Feature slug: `object-finalizers`
- Support: built in

Arrange execution of cleanup logic when objects become collectible.

## Embeddable scripting runtime

- Feature slug: `embeddable-scripting-runtime`
- Support: built in

Embed the language interpreter directly inside a host application with a small C API.

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: built in

Declare procedures supplied using an external calling convention.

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
