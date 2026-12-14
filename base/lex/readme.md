# Lex

Lex is the classic POSIX lexical analyzer generator that compiles regular-expression token specifications (`.l`) into table-driven deterministic finite automata in C. Rules resolve overlaps by longest match first and source order second, executing C actions when a token is recognized.

## Implementation notes

- Each `code.l` adheres strictly to POSIX Lex syntax without Flex-only `%option` extensions, defining named regular definitions, token rules returning integer token codes, and `yywrap()`.
- `01-sexp-grammar` tokenizes Benchmark 06 S-expressions (`(`, `)`, `let`, `call`, `neg`, arithmetic operators, signed floating-point numbers, identifiers, and `#` comments) using longest match to separate `-3.14` from binary `-` and `letter` from `let`.
- `02-json-grammar` tokenizes RFC 8259 JSON delimiters, strings with valid escapes, strict numbers, and literals, using a longer `-?0[0-9]+` error rule to flag leading-zero numbers as invalid tokens.
- Each `test.c` streams fixtures through `yyin` via `tmpfile()` and checks exact token sequences and invalid-token rejection.

## Trade-offs

- Compiled DFA tables scan input in linear time with minimal memory overhead and predictable worst-case throughput.
- Classic POSIX Lex relies on global scanner state (`yyin`, `yytext`, `yyleng`) and operates strictly at the regular-language level, leaving balanced nesting and recursive syntax to a companion parser such as Yacc.
