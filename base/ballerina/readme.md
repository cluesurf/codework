# Ballerina

Ballerina is a statically typed, garbage-collected programming language compiled to JVM bytecode with first-class network abstractions, union error types (`T|error`), structural records, and strand-based concurrency (`start` / `wait` futures and workers).

## Implementation notes

- Implements all eight general-purpose benchmarks (`01-hello-world` through `08-image-processing`) using only Ballerina's standard `ballerina/io`, `ballerina/http`, `ballerina/lang.array`, and `ballerina/lang.float` libraries.
- Each benchmark separates pure algorithm definitions in `code.bal` from CLI argument parsing and formatted stdout output in `test.bal`.
- `06-expression-evaluator` represents AST nodes with union record types and propagates exact structured error tags (`syntax_error`, `unbound_variable`, `unknown_function`, `arity_mismatch`, `division_by_zero`) using Ballerina's `error` union semantics.
- `07-concurrent-tasks` uses `ballerina/http` clients with per-job timeout configurations and bounded concurrent `future` batches via `start` and `wait`.
- `08-image-processing` reads and writes binary `P6` PPM and `P5` PGM buffers using `io:fileReadBytes` and `io:fileWriteBytes`.

## Trade-offs

Built-in HTTP clients, union error checking, and JSON/byte I/O simplify networked benchmarks, while JVM startup latency and boxed numeric abstractions add overhead on tight scalar loops compared to native AOT compilers.
