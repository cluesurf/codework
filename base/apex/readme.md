# Apex

Apex is Salesforce's statically typed, case-insensitive, object-oriented language compiled to bytecode on the multi-tenant Salesforce Lightning Platform runtime. It combines Java-like class syntax, automatic garbage collection, built-in collections (`List`, `Set`, `Map`), `Comparable` sorting, and native SOQL and DML integration under strict per-transaction CPU and heap governor limits.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure Apex classes with zero external managed packages.
- Each benchmark defines a deployable `public with sharing class` in `code.cls` and an anonymous Apex runner script in `test.cls` executed via `sf apex run --file {source}` after deploying `code.cls` to a scratch or developer org.
- `02-prime-sieve` uses a `List<Boolean>` sieve array and 64-bit `Long` accumulation for exact totals beyond 32-bit `Integer` limits.
- `03-binary-trees` allocates recursive `TreeNode` instances on the transaction heap.
- `04-word-frequency` scans ASCII letter sequences via `String.charAt`, accumulates counts in a `Map<String, Integer>`, and sorts a `List<WordEntry>` via `Comparable`.
- `05-matrix-multiplication` multiplies flat row-major `List<Double>` buffers in `i-k-j` order and formats exact 6-decimal strings using `Decimal.setScale(6, RoundingMode.HALF_UP)`.
- `06-expression-evaluator` models S-expressions with a virtual `ExprNode` class hierarchy, lexical `Map<String, Double>` copies, and a custom `EvalException` carrying all five structured error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because Apex runs inside a sandboxed multi-tenant cloud transaction without direct POSIX filesystem I/O, local loopback socket pools, or synchronous multi-threading. Governor limits (10 second synchronous CPU limit and 6 MB synchronous heap limit) also cap large local benchmark inputs compared to standalone runtimes.
