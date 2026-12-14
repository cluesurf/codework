# Ris

Ris is a Ruby-inspired compiled systems language by Priit Tark built on iyi (a fork of Crystal) with Goose-inspired tape memory instead of garbage collection. Functions, loops, and fibers bump-allocate onto a local tape that resets on scope exit, compiling to native code via LLVM.

## Implementation notes

- Upstream public repository: [rislang/ris](https://github.com/rislang/ris).
- Supports URL imports, `ris fmt`, `ris check`, `ris lsp`, and an MCP server (`ris mcp`).
- Licensed under Apache-2.0 WITH Swift-exception.

## Trade-offs

- Zero heap allocation eliminates garbage collection pauses while keeping Ruby-like readability and blocks.
- Retained values must be explicitly copied via `copy_to(owner)`, and Windows currently requires WSL2.
