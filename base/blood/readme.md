# Blood

Blood is a memory-safe systems programming language by Anomaly combining zero `unsafe` blocks, lexical ownership and value semantics, refinement types for static bounds-check elimination, typed `needs`/`fails` effects, and a definition-addressed self-hosting compiler.

## Implementation notes

- Official site: [blood-lang.org](https://blood-lang.org) and repository [anomalyco/blood](https://github.com/anomalyco/blood).
- Demonstrated via five pure-Blood native CLI tools (`bgrep`, `bfd`, `bdu`, `bjq`, `bawk`) targeting macOS ARM64, Linux x86_64/ARM64, and Windows x86_64.
- Licensed under MIT.

## Trade-offs

- Eliminates `unsafe` blocks and garbage collection while supporting millisecond incremental per-definition rechecks.
- Full compiler source and complete language reference are still preparing for public release.
