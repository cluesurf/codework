# Ragel

Ragel compiles executable finite state machines embedded in C, C++, Go, Rust, OCaml, or Java source files (`.rl`) into minimized table-driven or direct-threaded goto automata. Unlike pure lexer generators, Ragel lets authors attach actions to arbitrary state transitions (`@`, `%`, `>`, `$`), compose regular expressions with set difference and intersection, and build longest-match scanners (`|* ... *|`) with exact byte-range control.

## Implementation notes

- Each `code.rl` defines a Ragel scanner (`%%{ machine ...; ... }%%`) compiled to C via `ragel -C`, exporting a reusable scanning function without any `main()` routine.
- `01-sexp-grammar` scans Benchmark 06 S-expressions using longest-match resolution so `letter` scans as an identifier rather than `let`, and `-3.14` scans as a signed number while binary `-` scans as `TOK_MINUS`.
- `02-json-grammar` uses explicit hexadecimal byte ranges (`0x20..0x21 | 0x23..0x5B | 0x5D..0x7E | 0x80..0xFF`) and `xdigit{4}` for RFC 8259 strings alongside explicit error patterns for invalid escapes and leading-zero numbers (`-?0[0-9]+`).
- Each `test.c` calls the generated C scanner directly over in-memory fixtures and verifies exact token streams and error detection.

## Trade-offs

- Direct-threaded state machines with zero heap allocation deliver high byte-scanning throughput for wire protocols and lexers.
- Pure finite state machines cannot recognize unbounded nesting on their own, so recursive grammars require explicit call stacks (`fcall` and `fret`) or a companion parser layer.
