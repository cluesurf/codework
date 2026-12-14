# ReScript

ReScript is a soundly typed functional programming language derived from OCaml that compiles directly to readable JavaScript for Node.js and browser runtimes. It combines Hindley-Milner type inference, variant algebraic data types, exhaustive pattern matching, and zero-cost JavaScript external bindings.

## Implementation notes

- Implements all eight general-purpose benchmarks (`01-hello-world` through `08-image-processing`) with pure algorithms in `Code.res` and Node.js CLI harnesses in `Test.res`.
- `02-prime-sieve` uses typed byte arrays (`Uint8Array`) and exact `BigInt` sums to avoid 53-bit JavaScript float precision loss at large bounds.
- `03-binary-trees` and `06-expression-evaluator` use native ReScript algebraic variants (`type tree = Leaf | Node(tree, tree)` and `type expression = ...`) with exhaustive `switch` matching and `result` error propagation.
- `07-concurrent-tasks` uses `async`/`await` with bounded worker queues, `fetch`, and `AbortSignal.timeout`. `08-image-processing` reads and writes binary `P6` PPM and `P5` PGM files through Node's `node:fs` bindings and `Float64Array` buffers.

## Trade-offs

Sound static typing eliminates undefined-property failures and compiles cleanly to fast V8 bytecode, while Node.js runtime boundaries still require explicit `@module` external declarations for filesystem and OS bindings.
