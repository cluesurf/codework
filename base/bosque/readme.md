# Bosque

Bosque is a statically typed, regularized functional programming language developed at Microsoft Research to simplify automated reasoning, symbolic execution, and formal verification. It eliminates mutable references, reference equality, and unbounded loops in favor of immutable values, bulk collection pipelines (`List::map`, `List::filter`, `List::reduce`), explicit `recursive` annotations, and `requires` / `ensures` contracts.

## Implementation notes

- Implements six general-purpose algorithmic benchmarks (`01-hello-world` through `06-expression-evaluator`) using regularized immutable Bosque code in `code.bsq` imported from `test.bsq`.
- All iterations use explicit `recursive` functions and bulk `List` combinators rather than imperative `while` or `for` loops.
- `03-binary-trees` and `06-expression-evaluator` model recursive trees and AST expressions with algebraic `datatype` definitions and exhaustive `match` dispatch over `Result::ok` and `Result::err`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Bosque is a research prototype targeting verified pure computation and SMT symbolic checking rather than POSIX HTTP sockets or binary file I/O. Prohibiting in-place mutation and loops enables clean algebraic reasoning while imposing allocation overhead on dense numeric workloads such as matrix multiplication and prime sieving.
