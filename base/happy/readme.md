# Happy

Happy is an LALR(1) parser generator for Haskell modeled after Yacc and designed to pair with GHC and Alex. It compiles `.y` grammar specifications with Haskell type signatures, algebraic data constructors, and monadic error handlers (`%monad`) into pure Haskell modules.

## Implementation notes

- Each `code.y` compiles via `happy -o {buildDirectory}/Code.hs` into a typed `Code` module using `%monad { Either String } { (>>=) } { Right }` so parse failures return structured `Left` values rather than throwing runtime exceptions.
- `01-sexp-grammar` parses Benchmark 06 S-expressions into a typed Haskell `Expression` ADT using left-recursive `ArgumentList` reversed on completion for constant-depth LALR stack usage.
- `02-json-grammar` parses RFC 8259 JSON into a `JsonValue` ADT with left-recursive `MemberList` and `ElementList` productions.
- Each `test.hs` provides a total `Either String [Token]` lexer chained into `Code.parseProgram` or `Code.parseDocument` across valid and invalid inputs.

## Trade-offs

- Generated Haskell parsers integrate directly with algebraic datatypes, pure error monads, and GHC strictness optimizations without FFI glue.
- Grammar specifications remain separate from tokenization, and Happy lacks built-in parameterized combinators like Menhir's `separated_list`, so comma-separated lists are written explicitly.
