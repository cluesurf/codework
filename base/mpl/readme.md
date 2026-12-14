# MPL

Treat music compositions, arrangements, automation, and DSP signal graphs as typed deterministic programs that compile to MIDI and 48 kHz WAV without a DAW. Uses exact rational musical time, typed melody and rhythm algebras, and a multi-level IR backed by a built-in C++20 synthesis and mastering runtime for bit-reproducible renders.

## Implementation notes

- Upstream public repository: [empkirin/MPL](https://github.com/empkirin/MPL).
- MPL (Music Production Language) compiles `.mpl` scores in C++20 (`mplc`) through a multi-level IR into deterministic MIDI and 48 kHz WAV renders with built-in synthesizers and DSP mastering.
- Time uses exact rationals with physical musical units (`bpm`, `bars`, `st`) independent of MIDI PPQ or sample rate.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Declarative derivations, bounded control flow, and hashed render manifests guarantee bit-reproducible audio across runs.
- Offline text compilation does not replace interactive real-time DAW VST plugin hosting.
