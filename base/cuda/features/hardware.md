# CUDA Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Predicated execution

- Feature slug: `predicated-execution`
- Support: built in

Execute or suppress machine instructions based on condition flags without branching.

## Subgroup and warp shuffles

- Feature slug: `subgroup-and-warp-shuffles`
- Support: built in

Exchange register values directly across GPU threads in one warp without shared memory.

## Address space qualifiers

- Feature slug: `address-space-qualifiers`
- Support: built in

Annotate pointers and variables with global shared uniform or local memory spaces.

## Block shared memory

- Feature slug: `block-shared-memory`
- Support: built in

Declare storage shared among threads within a block.

## Kernel launches

- Feature slug: `kernel-launches`
- Support: built in

Invoke parallel device code with a grid and block shape.

## Workgroup barriers

- Feature slug: `workgroup-barriers`
- Support: built in

Synchronize cooperating invocations at a program point.
