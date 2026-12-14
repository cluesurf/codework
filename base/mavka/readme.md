# Mavka

Mavka is a gradually typed, garbage-collected general-purpose programming language designed natively around Ukrainian syntax, keywords (`дія`, `структура`, `якщо`, `поки`, `перебрати`, `вернути`, `кінець`), and diagnostics.

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) with reusable Ukrainian-syntax modules in `code.mavka` imported via `взяти` from `test.mavka`.
- ASCII `.mavka` filenames are used in this repository for cross-filesystem POSIX compatibility alongside the standard `.м` extension listed in the catalog.
- `02-prime-sieve` uses a mutable list of boolean composite flags to compute prime count, largest prime, and exact prime sum.
- `03-binary-trees` and `06-expression-evaluator` model tree and AST nodes with Mavka `структура` types and structured error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Mavka's standard interpreter focuses on scripting and education rather than high-throughput multithreaded HTTP pooling or binary PPM/PGM byte buffers. Native Ukrainian keywords lower the entry barrier for Ukrainian learners while keeping third-party package ecosystems smaller than mainstream English-keyword runtimes.
