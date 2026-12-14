# Dex Arrays

Multidimensional arrays tensors broadcasting and automatic differentiation.

## Automatic differentiation

- Feature slug: `automatic-differentiation`
- Support: built in
- Reference: https://shader-slang.org/

Compute exact program derivatives automatically through compiler-generated transforms.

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

## Size dependent arrays

- Feature slug: `size-dependent-arrays`
- Support: built in
- Reference: https://www.futhark-lang.org/blog/2020-03-15-futhark-0.15.1-released.html

Refer to dimension variables in array types.

## Einstein summation notation

- Feature slug: `einstein-summation-notation`
- Support: built in

Express multi-axis tensor contractions and transpositions through compact index labels.

## Parallel loops

- Feature slug: `parallel-loops`
- Support: built in

Specify iterations eligible for simultaneous execution.

## Reduction

- Feature slug: `reduction`
- Support: built in

Combine array elements using a reducing function.
