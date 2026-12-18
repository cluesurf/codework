# Zero

Zero (`zerolang`) is an experimental agent-first systems toolchain from Vercel Labs for verified Linux x86-64 machine code. Programs are authored directly as instruction-framed x86-64 hex bytes and checked by dual in-process x86-64 decoders, a frozen `zerolang-leaf-v1` opcode allowlist, CFG/loop termination proofs, and memory-bounds checks.

## Implementation notes

- Upstream public repository: [vercel-labs/zerolang](https://github.com/vercel-labs/zerolang).
- Uses the `pack-assembly` track (`01-hello-world`, `02-prime-sieve`, `03-dot-product`) with verified `zerolang-leaf-v1` instruction-framed hex leaves (`<= 128` bytes each) checked via `zero verify-leaf --file <path> --json`.
- Benchmarks `zero`'s dual-decoder + CFG + monotone loop termination + memory-bounds verification engine consistently across Linux x64, Linux arm64, and macOS arm64 (since `guest-exec` requires `ptrace`, which `codework`'s `seccomp-bpf` sandbox blocks).

## Trade-offs

- Dual-decoder verification, monotone loop proofs, and bounded leaf contracts eliminate hidden compiler and runtime layers.
- Restricted to a bounded Linux x86-64 scalar leaf subset (`zerolang-leaf-v1`) and explicitly pre-1 experimental software.
