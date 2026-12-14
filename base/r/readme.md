# R

R implementations of the eight `codework` core benchmarks using base R (`Rscript`), vectorized matrix and array primitives, and forked socket workers (`parallel::mclapply` with `socketSelect` timeouts) with zero external packages.

## Running locally

Verify all eight benchmarks with the repository harness:

```bash
node task/run.ts --language r
```
