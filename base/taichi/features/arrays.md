# Taichi Arrays

Multidimensional arrays tensors broadcasting and automatic differentiation.

## Automatic differentiation

- Feature slug: `automatic-differentiation`
- Support: built in
- Reference: https://shader-slang.org/

Compute exact program derivatives automatically through compiler-generated transforms.

## Differentiable GPU shaders

- Feature slug: `differentiable-gpu-shaders`
- Support: built in

Generate reverse-mode gradient kernels directly inside graphics and compute shaders.

## Forward and reverse mode AD

- Feature slug: `forward-and-reverse-mode-ad`
- Support: built in

Choose Jacobian-vector forward mode or vector-Jacobian reverse mode for gradients.

## Sparse tensor iteration

- Feature slug: `sparse-tensor-iteration`
- Support: built in

Compile loop nests automatically over compressed sparse tensor storage formats.

## Stencil operator

- Feature slug: `stencil-operator`
- Support: built in

Apply a function over moving neighborhoods of an array.

## Parallel loops

- Feature slug: `parallel-loops`
- Support: built in

Specify iterations eligible for simultaneous execution.
