# Tree-sitter

Tree-sitter is an incremental GLR parser generator designed for editors, syntax highlighters, and static analysis tools. Grammars are written in a declarative JavaScript DSL (`grammar.js`) and compiled ahead of time into self-contained C parsers with zero external runtime dependencies, concrete syntax trees, error recovery, and sub-millisecond incremental re-parsing on edits.

## Implementation notes

- Each `code.js` exports a pure Tree-sitter `grammar({ ... })` specification, while `test.txt` uses Tree-sitter's native corpus test format asserting exact S-expression CST structure and `:error` rejection cases via `tree-sitter test`.
- `01-sexp-grammar` sets `word: $ => $.identifier` so `let`, `call`, and `neg` keywords never split longer identifiers such as `letter`, and assigns named fields (`operator`, `left`, `right`, `name`, `value`, `body`, `callee`, `argument`) on list nodes.
- `02-json-grammar` separates `string_content` and `escape_sequence` using `token.immediate` inside `string` so RFC 8259 escape sequences are exposed as distinct CST nodes without skipping interior whitespace.

## Trade-offs

- Incremental concrete syntax trees with built-in error recovery handle partial and edited source files smoothly in interactive editors.
- Context-sensitive constructs such as indentation sensitivity or raw-string delimiters require writing a companion C external scanner (`scanner.c`).
