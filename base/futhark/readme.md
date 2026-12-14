# Futhark

Futhark is a pure functional data-parallel array language designed to compile nested array computations into fast sequential C, multicore C, OpenCL, or CUDA kernels.

## Implementation notes

- Compiled with `futhark c` using only the built-in Futhark prelude.
- Because Futhark is a pure compute-kernel language without CLI `argv` parsing, file I/O, networking, or recursive algebraic data types, each benchmark implements the core algorithm directly as a Futhark `entry main` kernel.
- Recursive structures in `03-binary-trees` and `06-expression-evaluator` are encoded as flat arrays with explicit iterative stacks so they compile cleanly without recursion.
