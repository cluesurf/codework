# Halide Arrays

Multidimensional arrays tensors broadcasting and automatic differentiation.

## Automatic differentiation

- Feature slug: `automatic-differentiation`
- Support: built in
- Reference: https://shader-slang.org/

Compute exact program derivatives automatically through compiler-generated transforms.

## Compute placement

- Feature slug: `compute-placement`
- Support: built in

Select where a producer is evaluated within consumer loops.

## Explicit schedules

- Feature slug: `explicit-schedules`
- Support: built in

Describe tiling fusion and placement separately from algorithm definitions.

## First class index domains

- Feature slug: `first-class-index-domains`
- Support: built in

Represent the index set separately from the array it indexes.

## Forward and reverse mode AD

- Feature slug: `forward-and-reverse-mode-ad`
- Support: built in

Choose Jacobian-vector forward mode or vector-Jacobian reverse mode for gradients.

## Named tensor dimensions

- Feature slug: `named-tensor-dimensions`
- Support: built in

Index and type-check tensor axes by semantic names instead of fragile positional integers.

## Stencil operator

- Feature slug: `stencil-operator`
- Support: built in

Apply a function over moving neighborhoods of an array.

## Parallel loops

- Feature slug: `parallel-loops`
- Support: built in

Specify iterations eligible for simultaneous execution.

## Reduction

- Feature slug: `reduction`
- Support: built in

Combine array elements using a reducing function.
