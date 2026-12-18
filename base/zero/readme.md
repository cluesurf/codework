# Zero

Zero (`zerolang`) is an experimental agent-first systems toolchain from Vercel Labs for verified Linux x86-64 machine code. Programs are authored directly as instruction-framed x86-64 hex bytes and checked by dual in-process x86-64 decoders, a frozen `zerolang-leaf-v1` opcode allowlist, CFG/loop termination proofs, and memory-bounds checks before execution inside `guest-exec`.

## Implementation notes

- Upstream public repository: [vercel-labs/zerolang](https://github.com/vercel-labs/zerolang).
- Uses the `pack-assembly` track (`01-hello-world`, `02-prime-sieve`, `03-dot-product`) with verified `zerolang-leaf-v1` hex leaves (`<= 128` bytes each) executed via `zero run-leaf --code <path> --stdin-hex ... --json`.
- `guest-exec` executes verified x86-64 leaves natively inside a Linux x86-64 isolated sandbox (`seccomp-bpf` + Landlock + namespaces), so execution benchmarks run on Linux x86-64 bare metal.

## Trade-offs

- Dual-decoder verification, monotone loop proofs, and isolated `guest-exec` execution eliminate hidden compiler and runtime layers.
- Restricted to a bounded Linux x86-64 scalar leaf subset (`zerolang-leaf-v1`) and explicitly pre-1 experimental software.
