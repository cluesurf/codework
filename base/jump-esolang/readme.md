# JUMP

JUMP (hosted at `synthalorian/esolang`) is a two-dimensional stack-based esoteric programming language where the instruction pointer moves across the source grid exclusively in deterministic chess-knight L-shapes.

## Implementation notes

- Upstream public repository: [synthalorian/esolang](https://github.com/synthalorian/esolang).
- Implemented as a Rust interpreter (`jump`) with step-by-step stack debugging (`--step`) and an optional WebAssembly canvas visualizer.
- Licensed under Apache-2.0.

## Trade-offs

- Deterministic knight-move priority order makes 2D execution easy to visualize.
- Deliberately impractical to author nontrivial programs by hand without grid layout generators.
