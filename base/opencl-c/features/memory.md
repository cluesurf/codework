# OpenCL C Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://registry.khronos.org/OpenCL/specs/3.0-unified/html/OpenCL_C.html

Guarantee spatial and temporal memory safety statically without tracing collection.
