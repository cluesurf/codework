# Q#

Q# is a statically typed domain-specific language for quantum algorithms and hybrid classical-quantum computation. It cleanly separates side-effectful quantum `operation` blocks from deterministic classical `function` blocks and compiles to Quantum Intermediate Representation (QIR) or runs on local state-vector simulators.

## Implementation notes

- Implements the Scientific and Statistical subset of `pack-scientific-hdl-gpu` (`01-prime-sieve`, `02-matrix-multiplication`, `03-group-summary`) with pure Q# classical functions in `code.qs` and diagnostic assertions using `Std.Diagnostics.Fact` in `test.qs`.
- `01-prime-sieve` computes prime count, largest prime, and 64-bit prime sum via a dense mutable `Bool[]` array using copy-and-update (`w/=`).
- `02-matrix-multiplication` computes row-major `Double[]` matrix products and reports size, trace, total sum, and corner entries. `03-group-summary` aggregates observations by category for count, mean, median, and population standard deviation.

## Omitted benchmarks and trade-offs

General POSIX CLI tasks requiring filesystems, binary image I/O, or HTTP networking (`04-word-frequency`, `07-concurrent-tasks`, `08-image-processing`) are omitted because Q# executes inside a managed quantum simulator or QIR host runtime without POSIX OS bindings. Copy-and-update array semantics (`w/=`) keep values immutable by default while adding overhead on dense classical loops compared to C or Rust.
