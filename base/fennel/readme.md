# Fennel

Fennel is a dynamically typed, garbage-collected Lisp dialect that compiles directly to readable Lua with zero runtime library overhead. It preserves full Lua table semantics, C/LuaJIT interoperability, and `io` file operations while adding lexical bindings, macros, and structural pattern matching.

## Implementation notes

- Implements seven general-purpose benchmarks (`01-hello-world` through `06-expression-evaluator` and `08-image-processing`) with reusable modules in `code.fnl` loaded from `test.fnl` via `--add-fennel-path`.
- `02-prime-sieve` marks composites in a flat Lua table and accumulates integer prime counts and sums cleanly.
- `06-expression-evaluator` uses Fennel `match` destructuring over tagged AST tables and `pcall` structured error propagation.
- `08-image-processing` reads raw `P6` PPM bytes via `io.open(..., "rb")` and writes normalized `P5` PGM bytes via `string.char`.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` is omitted because standard Lua and Fennel include no built-in TCP/HTTP socket library or preemptive OS threading without external C modules such as `luasocket`. Compiling directly to plain Lua keeps output small and embeddable while inheriting Lua's dynamic typing and 1-based sequence indexing.
