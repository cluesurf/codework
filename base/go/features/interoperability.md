# Go Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Direct C header import

- Feature slug: `direct-c-header-import`
- Support: built in

Parse C headers directly inside the compiler without writing manual FFI bindings.

## Link name injection

- Feature slug: `link-name-injection`
- Support: built in

Redirect a declaration to a specific linker symbol via a compiler directive.

## WebAssembly Component Model WIT

- Feature slug: `webassembly-component-model-wit`
- Support: built in
- Reference: https://component-model.bytecodealliance.org/design/wit.html

Share rich high-level types and virtualized capabilities across languages via WIT interfaces.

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

## Foreign function declarations

- Feature slug: `foreign-function-declarations`
- Support: library

Declare procedures supplied using an external calling convention.

## Top level statements

- Feature slug: `top-level-statements`
- Support: unsupported

Execute file level instructions without a user written entry function.
