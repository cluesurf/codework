# Menhir

Menhir is an LR(1) parser generator for OCaml that compiles declarative `.mly` specifications into statically typed OCaml modules (`code.ml` and `code.mli`). Unlike classical Yacc, Menhir accepts full canonical LR(1) grammars, ships a standard library of parameterized grammar combinators (`separated_list`, `nonempty_list`, `delimited`, `option`), explains conflicts with concrete counterexample sentences, and supports verified parser extraction to Coq/Rocq.

## Implementation notes

- Each `code.mly` defines algebraic AST types in its header, declares typed `%token` constructors, and constructs strongly typed OCaml ASTs using Menhir's built-in `nonempty_list` and `separated_list` parameterized rules.
- `01-sexp-grammar` parses Benchmark 06 S-expressions directly into a typed `expr` algebraic datatype (`Number`, `Ident`, `Neg`, `Binary`, `Let`, `Call`).
- `02-json-grammar` parses RFC 8259 JSON directly into a typed `json` algebraic datatype (`Object`, `Array`, `String`, `Number`, `Bool`, `Null`) using `separated_list(COMMA, member)` and `separated_list(COMMA, value)`.
- Each `test.ml` supplies a self-contained lexer driving `Code.program` or `Code.json`, verifies exact parsed AST values on valid inputs, and verifies `Code.Error` or lexical failure on invalid inputs.

## Trade-offs

- Parameterized rules and OCaml's static type system keep grammar specifications concise while preventing semantic-action type errors at compile time.
- Menhir remains separate from lexing, requiring an accompanying `ocamllex` or custom token stream.
