# NERD

NERD (No Effort Required, Done) is a C-implemented compiler emitting LLVM IR and native binaries via `clang`. It bets that BPE tokenizers encode plain English words more compactly than symbolic punctuation, replacing operators with keywords (`plus`, `minus`, `eq`, `mod`, `done`) and embedding `http`, `mcp`, and `llm` primitives directly in the grammar.

## Implementation notes

- Upstream public repository: [Nerd-Lang/nerd-lang-core](https://github.com/Nerd-Lang/nerd-lang-core).
- `01-hello-world` puts a `greeting` function in `code.nerd` and `fn main` calling `out "Hello, world!"` in `test.nerd`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Word-based operators and a single-binary C-to-LLVM compiler keep the surface small and fast to execute.
- Lack of a static type checker, contract system, or multi-line statement delimiters leaves correctness checking to runtime observation, and the repository marks itself as early-stage.
