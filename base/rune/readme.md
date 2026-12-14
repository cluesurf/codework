# Rune

Rune is a small compiled CLI scripting language by Haki implemented in Zig that lowers typed imperative programs to LLVM IR and links native executables via Clang.

## Implementation notes

- Upstream public repository: [shellhaki/rune](https://github.com/shellhaki/rune).
- Supports `rune check`, `rune build`, `--emit-llvm`, and `--emit-asm` with integer, boolean, string, and void types, optional semicolons, `print`/`println`/`cin`, `if`/`else`, and `while`.
- No license file is currently published in the repository.

## Trade-offs

- Compiles cleanly to native binaries with minimal syntax overhead for small command-line programs.
- Early prototype without structs, arrays, iterators, or finalized memory and error-handling semantics yet.
