<!--
Use this template when adding, migrating, fixing, or optimizing benchmark implementations for an existing language under base/<slug>/benchmarks/.
-->

## Update benchmark

### Checklist

- [ ] Kept pure algorithm logic in `code.<ext>` and CLI argument parsing, fixture loading, and `--iterations <k>` handling in `test.<ext>`
- [ ] Followed every input, output, edge-case, and tolerance rule in `rule/<benchmark>/specification.md`
- [ ] Updated `category` and `tags` in `base/<slug>/language.json` if execution properties changed (for example adding `multithreaded`, `simd`, `unsafe`, or `external_dependencies`)
- [ ] Verified locally with `node task/run.ts --language <slug>` (and `--iterations 5` where applicable) with all affected benchmarks reporting `PASS`
- [ ] Confirmed zero hardcoded fixture answers, zero external network calls, and zero committed `tmp/` reports or unrelated language changes

### Benchmark summary

| Field | Value |
| --- | --- |
| Language slug | |
| Benchmarks touched | |
| Change kind | `new` / `split-migration` / `bugfix` / `optimization` |
| Category or tag changes | none / describe |
| Toolchain version tested | |

### Summary of change

Explain what changed and why. If this is an optimization PR, note what changed in the algorithm or memory layout and verify it still fits the declared category.

### Local verification output

Paste the output of `node task/run.ts --language <slug>` below.

```text
```
