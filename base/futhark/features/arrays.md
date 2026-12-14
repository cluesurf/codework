# Futhark Arrays

Multidimensional arrays tensors broadcasting and automatic differentiation.

## Automatic differentiation

- Feature slug: `automatic-differentiation`
- Support: built in
- Reference: https://shader-slang.org/

Compute exact program derivatives automatically through compiler-generated transforms.

## Forward and reverse mode AD

- Feature slug: `forward-and-reverse-mode-ad`
- Support: built in

Choose Jacobian-vector forward mode or vector-Jacobian reverse mode for gradients.

## Named tensor dimensions

- Feature slug: `named-tensor-dimensions`
- Support: built in

Index and type-check tensor axes by semantic names instead of fragile positional integers.

## Replication by counts

- Feature slug: `replication-by-counts`
- Support: built in

Repeat each element according to a corresponding count.

## Size dependent arrays

- Feature slug: `size-dependent-arrays`
- Support: built in
- Reference: https://www.futhark-lang.org/blog/2020-03-15-futhark-0.15.1-released.html

Refer to dimension variables in array types.

## Axis permutation

- Feature slug: `axis-permutation`
- Support: built in

Reorder dimensions of an array.

## Boolean compression

- Feature slug: `boolean-compression`
- Support: built in

Select elements by an aligned truth mask.

## Parallel loops

- Feature slug: `parallel-loops`
- Support: built in

Specify iterations eligible for simultaneous execution.

## Prefix scan

- Feature slug: `prefix-scan`
- Support: built in

Compute cumulative reductions across an array.

## Reduction

- Feature slug: `reduction`
- Support: built in

Combine array elements using a reducing function.

## Reshape

- Feature slug: `reshape`
- Support: built in

Construct an array with specified dimensions from existing elements.
