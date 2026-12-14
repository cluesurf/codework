# Luau

Luau is a gradually typed, garbage-collected dialect of Lua 5.1 developed by Roblox with structural type checking (`--!strict`), compact binary `buffer` objects, generalized iteration, and optional native x86-64 and ARM64 code generation (`--codegen`).

## Implementation notes

- Implements six general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator`) in `--!strict` Luau with pure algorithms in `code.luau` loaded via `require("./code")` from `test.luau`.
- `02-prime-sieve` uses Luau's built-in `buffer.create` byte array (`buffer.readu8` / `buffer.writeu8`) to avoid boxed hash-table overhead.
- `03-binary-trees` and `06-expression-evaluator` use typed table records and tagged union types with explicit error propagation.
- Because the standalone `luau` CLI intentionally omits `io` and `os` filesystem libraries for sandbox security, `04-word-frequency`, `05-matrix-multiplication`, and `06-expression-evaluator` accept pure text inputs in `code.luau` and verify deterministic sample payloads in `test.luau` (and accept CLI arguments when run under host runtimes such as Lune).

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because the standard Luau VM deliberately excludes POSIX filesystem, raw socket, and OS thread APIs to keep embedded sandboxes isolated.
