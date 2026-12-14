# Objective-C Interoperability

FFI calling conventions ABI compatibility reflection and runtime hosting.

## Automatic bridging

- Feature slug: `automatic-bridging`
- Support: built in

Import foreign declarations into native type and method conventions.

## Direct C header import

- Feature slug: `direct-c-header-import`
- Support: built in

Parse C headers directly inside the compiler without writing manual FFI bindings.

## Dynamic class construction

- Feature slug: `dynamic-class-construction`
- Support: built in

Create class objects during ordinary execution.

## Method forwarding

- Feature slug: `method-forwarding`
- Support: built in

Redirect an unrecognized invocation to another receiver.

## Object finalizers

- Feature slug: `object-finalizers`
- Support: built in

Arrange execution of cleanup logic when objects become collectible.

## Designated entry point

- Feature slug: `designated-entry-point`
- Support: built in

Begin ordinary executable programs at a named function.

## Dynamic member enumeration

- Feature slug: `dynamic-member-enumeration`
- Support: built in

Inspect an object’s available attributes by name.

## Dynamic shared library export

- Feature slug: `dynamic-shared-library-export`
- Support: built in

Compile native modules as C-callable shared libraries for consumption by other hosts.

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
