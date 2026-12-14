# Fai

Give humans and AI coding agents a small, pure, natively compiled ML language where explicit capability rows, inline examples, and property tests sit beside every definition. Combines F#-shaped indentation-sensitive syntax, Koka-inspired effect rows after /, reference counting with reuse optimization, mandatory public signatures, and executable example and forall clauses.

## Implementation notes

- Upstream public repository: [Krzysztof-Cieslak/fai](https://github.com/Krzysztof-Cieslak/fai).
- Fai is a strict pure functional ML language compiled natively from Rust with Koka-style effect rows, open capability records, and inline `example:` / `forall` property checks.
- Prebuilt toolchains target Linux, macOS, and Windows on x86-64 and ARM64.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Explicit public signatures, effect rows, and executable inline properties tighten feedback loops for both humans and AI coding agents.
- As an early v0.1.0 release, language APIs and standard packages remain subject to change.
