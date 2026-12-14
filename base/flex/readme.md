# Flex

Flex (Fast Lexical Analyzer Generator) is a modern open-source implementation of Lex that generates high-speed DFA scanners in C and C++. Beyond POSIX Lex, Flex adds `%option reentrant` for thread-safe scanner instances (`yyscan_t`), `--header-file` generation, `%option nodefault` exhaustiveness checking, exclusive start conditions (`%x`), and in-memory buffer scanning via `yy_scan_string`.

## Implementation notes

- Each `code.l` enables `%option reentrant noyywrap nounput noinput nodefault 8bit` so every character is explicitly handled without silent fallback output and without global state.
- `01-sexp-grammar` tokenizes Benchmark 06 S-expressions cleanly with reentrant `yylex(scanner)`.
- `02-json-grammar` uses an exclusive start condition (`%x JSON_STRING`) to validate RFC 8259 string contents, control-character exclusions, and four-hex-digit `\u` escape sequences incrementally while rejecting leading-zero numbers (`-?0[0-9]+`).
- Each `test.c` includes the generated `lexer.h` and scans fixture strings directly in memory via `yylex_init`, `yy_scan_string`, and `yylex_destroy`.

## Trade-offs

- Reentrant scanners with `%option nodefault` eliminate global-state hazards and catch missing lexer patterns at generator time.
- Like Lex, Flex recognizes only regular languages and relies on a companion parser such as Bison to validate nested recursive structure.
