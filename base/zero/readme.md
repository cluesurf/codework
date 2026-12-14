# Zero

Zero (zerolang) is an experimental agent-first systems project from Vercel Labs. First released in May 2026 as a capability-explicit systems language (`pub fun main(world: World)`) with structured JSON diagnostics and direct binary emitters, its repository evolved into a verified hex-machine-code development system where agents edit fixed byte ranges of a pinned Linux x86-64 static PIE ELF64 envelope checked by dual instruction decoders and a disposable guest runner.

## Implementation notes

- Upstream public repository: [vercel-labs/zerolang](https://github.com/vercel-labs/zerolang).
- `01-hello-world` keeps a starter stub reflecting Zero's documented `World` capability greeting syntax in `code.zero` and `test.zero` while noting that newer revisions operate on pinned hex ELF64 image artifacts rather than `.zero` text source.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Fail-closed dual-decoder verification, atomic receipts, and sub-10 KiB envelopes eliminate hidden runtime layers and prose-only error loops.
- The project is explicitly an unstable pre-1 Vercel Labs experiment targeting a narrow Linux x86-64 subset.
