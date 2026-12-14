# Goth

Goth is an experimental LLM-oriented functional programming language by Sigilante with Unicode mathematical operators, box-drawn function definitions, De Bruijn subscript indices, tensor reductions, uncertainty intervals, and runtime contract clauses.

## Implementation notes

- Upstream public repository: [sigilante/goth](https://github.com/sigilante/goth) and site [goth.pink](https://goth.pink).
- Canonical execution runs through a Rust tree-walking interpreter with REPL and Jupyter kernel support, while the earlier MLIR/LLVM backend (`gothic`) is shelved.
- Licensed under MIT.

## Trade-offs

- Compact one-to-one source-to-AST syntax and mathematical glyphs reduce token count for language models.
- Static type checking, refinement solving, and effect enforcement remain incomplete, and execution is interpreted.
