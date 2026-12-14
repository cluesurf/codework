# P4

P4 (P4_16) is a statically typed domain-specific language for programmable network data planes, switches, SmartNICs, and eBPF packet pipelines. Programs define explicit bit-accurate packet headers, parser state machines, stateful register arrays, and match-action control blocks that compile to line-rate hardware targets.

## Implementation notes

- Implements the Hardware Description subset of `pack-scientific-hdl-gpu` (`01-alu-combinational`, `02-fifo-sync`, `03-crc32-pipeline`) targeting `P4_16` on the standard `v1model` architecture.
- Each benchmark isolates reusable P4 header types and control logic in `code.p4` and wraps them in a complete compilable `v1model` pipeline harness in `test.p4`.
- `01-alu-combinational` executes 32-bit `ADD`, `SUB`, `AND`, `OR`, and `XOR` packet actions with a zero flag. `02-fifo-sync` implements a fixed-depth synchronous ring buffer using `register<bit<32>>` with head, tail, count, `full`, and `empty` status bits. `03-crc32-pipeline` computes deterministic CRC-32 accumulation over 32-bit packet words via `v1model`'s `HashAlgorithm.crc32`.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because P4 forbids unbounded loops, recursion, dynamic heap allocation, and OS syscalls to guarantee bounded packet processing latency per clock cycle.
