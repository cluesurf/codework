# Jakt

Jakt is a memory-safe, statically typed systems programming language from SerenityOS that transpiles to C++20 and compiles to native binaries. It provides reference-counted classes, bounds-checked arrays, checked integer arithmetic, algebraic `enum` types, and explicit `throws` error propagation without raw pointer arithmetic in safe code.

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) with pure algorithms in `code.jakt` imported from `test.jakt`.
- `02-prime-sieve` allocates a dense `[u8]` array and accumulates exact 64-bit `u64` prime counts and sums.
- `03-binary-trees` and `06-expression-evaluator` use `boxed enum` recursive types (`TreeNode`, `Expression`) with `match` expressions and explicit `EvalOutcome` error tagging.
- `04-word-frequency`, `05-matrix-multiplication`, and `06-expression-evaluator` read input files via `File::open_for_reading`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Jakt's experimental standard library does not yet ship a portable cross-platform HTTP client or thread pool outside SerenityOS C++ interop. Transpiling to C++20 keeps native interop direct while adding reference-counting overhead and experimental compiler build constraints.
