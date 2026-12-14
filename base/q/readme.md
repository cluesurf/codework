# q

q is Kx Systems' dynamically typed, reference-counted vector and columnar table language built on top of K inside the kdb+ engine. It evaluates expressions right to left without operator precedence, pairs concise vector primitives with SQL-like queries (`select`, `update`, `group`), and stores 64-bit `long` integers and IEEE-754 `float` doubles in contiguous typed vectors.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure standard q primitives with zero external scripts or C shared objects.
- `buildCommand` concatenates `code.q` and `test.q` into `{buildDirectory}/program.q` so pure reusable functions stay cleanly separated from `.z.x` CLI parsing, `--iterations` loops, and `-1` stdout output.
- `02-prime-sieve` marks composite indices over a boolean vector (`1b` / `0b`) and extracts exact 64-bit count, last prime, and sum via `where`, `count`, `last`, and `sum`.
- `03-binary-trees` builds nested general lists and traverses them recursively.
- `04-word-frequency` vectorizes ASCII lowercasing over raw bytes (`read1`), extracts word boundaries with boolean transition masking (`where`), groups words via `group`, and sorts deterministically using `iasc` followed by stable `idesc`.
- `05-matrix-multiplication` uses q's built-in IEEE-754 matrix multiply `left mmu right` with diagonal indexing `./:` and an explicit 6-decimal formatter normalizing `-0.000000`.
- `06-expression-evaluator` models lexical scopes with typed symbol-to-float dictionaries (`(`symbol$())!(`float$())`) and enforces all five structured error tags.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because standard single-process q runs without built-in multithreaded HTTP client pools or binary image processing pipelines. Right-to-left evaluation and scalar recursion in `06-expression-evaluator` are less natural than q's vectorized table and array primitives, and production kdb+ deployments rely on commercial licensing.
