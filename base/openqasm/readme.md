# OpenQASM

OpenQASM 3.0 (Open Quantum Assembly Language) is a statically typed imperative assembly specification for quantum circuits, gate definitions, mid-circuit measurements, and real-time classical control flow. It bridges hardware-level qubit instructions with deterministic classical registers and fixed-size arrays.

## Implementation notes

- Implements all three Assembly and Low-Level ISA domain pack benchmarks (`01-hello-world`, `02-prime-sieve`, `03-dot-product`) in OpenQASM 3.0 with reusable subroutine and gate definitions in `code.qasm` included from `test.qasm`.
- `01-hello-world` defines a deterministic two-qubit Bell state preparation gate alongside a classical output register check.
- `02-prime-sieve` uses a fixed-size classical `array[bool, 101]` byte sieve with bounded loops to count primes up to `100` (`25` primes, sum `1060`).
- `03-dot-product` computes the explicit integer inner product over two eight-element classical `array[int[64], 8]` vectors (`2040`).

## Omitted benchmarks and trade-offs

General POSIX CLI benchmarks (`03-binary-trees`, `04-word-frequency`, `07-concurrent-tasks`, `08-image-processing`) are omitted because OpenQASM 3.0 targets quantum control electronics and circuit simulators without dynamic heap allocation, filesystems, or network stacks. Static compile-time array sizes keep real-time controller timing bounded while limiting general-purpose data structures.
