# AssemblyScript

AssemblyScript is a statically typed variant of TypeScript that compiles directly to compact WebAssembly via Binaryen. It replaces JavaScript dynamic numbers with explicit WebAssembly numeric types (`i32`, `i64`, `f64`), typed linear memory arrays (`Uint8Array`, `Float64Array`), and a lightweight incremental garbage collector (`itcms`).

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) with pure algorithms in `code.ts` imported by `test.ts`.
- `02-prime-sieve` uses `Uint8Array` with `unchecked` linear-memory indexing and exact 64-bit `i64` prime sums.
- `03-binary-trees` and `06-expression-evaluator` use explicit class hierarchies (`TreeNode`, `Expression`) with tagged `kind` discriminants and structured error result objects.
- `04-word-frequency`, `05-matrix-multiplication`, and `06-expression-evaluator` expose deterministic pure entrypoints in `code.ts` and verify output formatting in `test.ts` without assuming browser-only APIs.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard AssemblyScript compiles to sandboxed WebAssembly modules without built-in HTTP networking, OS worker threads, or POSIX file streams unless paired with host-specific WASI shims. Strict WebAssembly numeric semantics produce tiny modules while disallowing dynamic TypeScript idioms such as `any` and general closures.
