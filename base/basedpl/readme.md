# BasedPL

BasedPL (BPL) is an APL-derived array programming language from Answer.AI drawing ideas from J and BQN. Written in Rust and distributed as a standalone `bpl` executable, Jupyter kernel, and Python API, it pairs BQN-style based arrays and space-grouped bracket vectors with leading-axis broadcasting, string-keyed named axes, and exact rational numbers.

## Implementation notes

- Upstream public repository: [AnswerDotAI/basedpl](https://github.com/AnswerDotAI/basedpl).
- `01-hello-world` puts the upstream tacit mean and keyed-axes example in `code.bpl` and the upstream tacit mean plus summation example in `test.bpl`, executed by `bpl`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Concise array trains, named axes, and exact rationals express matrix and tabular operations in a few glyphs.
- Non-ASCII Unicode glyph notation requires backtick completion or custom keyboard layouts to enter smoothly, and array types are checked dynamically at runtime.
