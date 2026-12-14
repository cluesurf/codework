# ArkTS

ArkTS is a statically typed language derived from TypeScript for HarmonyOS and OpenHarmony, compiled by `es2panda` into Ark bytecode (`.abc`) for the ArkCompiler runtime. It removes dynamic JavaScript object-layout mutations, `any`, and `unknown` so classes, typed arrays, and methods compile with predictable static layouts.

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) obeying strict ArkTS static typing rules (nominal classes, explicit return types, zero `any` or untyped object literals) with pure algorithms in `code.ets` imported by `test.ets`.
- `02-prime-sieve` uses dense `Uint8Array` storage and `bigint` / 64-bit integer accumulation for exact prime sums.
- `03-binary-trees` and `06-expression-evaluator` use nominal classes (`TreeNode`, `Expression`, `EvalOutcome`) with explicit discriminated kinds and deterministic error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standalone `ark` bytecode execution outside the full HarmonyOS application SDK does not expose uniform POSIX filesystem and HTTP socket modules. Restricting dynamic TypeScript features improves AOT predictability while requiring nominal class wrappers instead of ad-hoc structural objects.
