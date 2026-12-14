# LALRPOP

LALRPOP is an LR(1) parser generator for Rust that compiles `.lalrpop` grammars into zero-unsafe Rust parser modules returning typed `Result<T, ParseError<...>>` values. It ships with an integrated regex lexer (`match { ... } else { ... }`), parameterized grammar macros (`Comma<T>`), automatic shift-reduce conflict diagnostics, and direct Rust enum construction inside semantic actions.

## Implementation notes

- Each `code.lalrpop` uses LALRPOP's built-in `match` lexer and typed Rust AST constructors without an external tokenizer.
- `01-sexp-grammar` places keywords (`let`, `call`, `neg`) and signed numbers in the primary `match` tier and `IDENT` in the `else` tier so longest-match keeps `letter` an identifier while exact keywords bind to their list forms.
- `02-json-grammar` defines a strict `Comma<T>` macro requiring a final element after every comma (rejecting RFC 8259 trailing commas such as `{"a": 1,}`) alongside regex-validated escape sequences and leading-zero-free numbers.
- Each `test.rs` defines the AST module, invokes the generated parser across valid and invalid fixtures, and checks `is_ok()` and `is_err()` results.

## Trade-offs

- Integrated lexing, parameterized macros, and Rust's type checker eliminate mismatched token headers and unsafe parser stacks.
- Compiled parsers depend on `lalrpop-util` and `regex` crates when using the built-in lexer, increasing clean build time compared with minimal hand-written recursive descent parsers.
