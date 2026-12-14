# Bison

GNU Bison is a general-purpose parser generator supporting LALR(1), IELR(1), canonical LR(1), and GLR parsing across C, C++, D, and Java backends. Modern Bison grammars use `%define api.pure full` for reentrant thread-safe parsers, `%param` state threading, `%define parse.error detailed` diagnostics, and typed semantic values without global variables.

## Implementation notes

- Each `code.y` requires Bison 3.2+ (`%require "3.2"`), declares `%define api.pure full` and `%define parse.error detailed`, threads a `ParserState *state` parameter cleanly through both `yyparse` and `yylex`, and computes AST node counts through typed integer semantic actions (`%define api.value.type { int }`).
- `01-sexp-grammar` parses Benchmark 06 S-expressions with zero conflicts and records the synthesized AST node count into `state->node_count`.
- `02-json-grammar` parses RFC 8259 JSON values, objects, and arrays using left-recursive member and element lists and records parsed value node counts into `state->node_count`.
- Each `test.c` includes generated `parser.tab.h` and verifies both valid AST node counts and rejection of malformed inputs.

## Trade-offs

- Pure reentrant C parsers with detailed error reporting combine LALR(1) linear-time throughput with clean library embedding and zero global state.
- Bison remains decoupled from tokenization, so callers must maintain an aligned Flex or hand-written lexer sharing token definitions via the generated header.
