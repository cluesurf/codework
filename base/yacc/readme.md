# Yacc

Yacc (Yet Another Compiler-Compiler) is the classic POSIX LALR(1) bottom-up parser generator. It compiles context-free grammar productions in `.y` files into compact shift-reduce parse tables in C (`y.tab.c` and `y.tab.h`) that execute in linear time with a small explicit value and state stack.

## Implementation notes

- Each `code.y` adheres strictly to POSIX Yacc syntax (`%token`, `%start`, `%%`) with zero shift-reduce or reduce-reduce conflicts, avoiding GNU Bison-specific directives.
- `01-sexp-grammar` defines the LALR(1) grammar for Benchmark 06 S-expressions (`neg`, binary arithmetic, `let`, `call` with left-recursive `argument_list`, numbers, and identifiers).
- `02-json-grammar` defines the RFC 8259 JSON grammar (`object`, `member_list`, `array`, `element_list`, `value`) using left-recursive comma-separated lists for constant-depth LALR stack usage.
- Each `test.c` includes generated `y.tab.h`, implements a self-contained in-memory `yylex()` tokenizer and `yyerror()`, and verifies acceptance of valid fixtures and rejection of invalid inputs via `yyparse()`.

## Trade-offs

- Table-driven LALR(1) parsers run in strict `O(n)` time with small binary footprints and detect grammar ambiguities statically at build time.
- POSIX Yacc relies on global parser state (`yylval`, `yychar`) and requires pairing with an external lexer (`yylex()`).
