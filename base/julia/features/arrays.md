# Julia Arrays

Multidimensional arrays tensors broadcasting and automatic differentiation.

## Fused dotted calls

- Feature slug: `fused-dotted-calls`
- Support: built in
- Reference: https://docs.julialang.org/en/v1/manual/functions/

Combine nested elementwise calls into a single traversal.

## Sparse tensor iteration

- Feature slug: `sparse-tensor-iteration`
- Support: built in

Compile loop nests automatically over compressed sparse tensor storage formats.

## Array broadcasting

- Feature slug: `array-broadcasting`
- Support: built in

Expand compatible dimensions while applying elementwise operations.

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

## Automatic differentiation

- Feature slug: `automatic-differentiation`
- Support: library
- Reference: https://shader-slang.org/

Compute exact program derivatives automatically through compiler-generated transforms.

## Forward and reverse mode AD

- Feature slug: `forward-and-reverse-mode-ad`
- Support: library

Choose Jacobian-vector forward mode or vector-Jacobian reverse mode for gradients.

## Einstein summation notation

- Feature slug: `einstein-summation-notation`
- Support: library

Express multi-axis tensor contractions and transpositions through compact index labels.

## Interval arithmetic

- Feature slug: `interval-arithmetic`
- Support: library

Track guaranteed numeric error bounds across floating-point computations.

## Symbolic differentiation and algebra

- Feature slug: `symbolic-differentiation-and-algebra`
- Support: library

Transform mathematical formulas analytically as symbolic expression trees.
