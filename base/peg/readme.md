# PEG

Parsing Expression Grammars (introduced by Bryan Ford) define deterministic top-down recognizers using prioritized ordered choice (`/`), greedy repetition (`*`, `+`, `?`), and zero-width syntactic predicates (`&`, `!`). Because ordered choice always commits to the first matching branch, every well-formed PEG grammar is unambiguous by construction and integrates lexical and syntactic rules in one unified specification.

## Implementation notes

- Each `code.peg` uses standard `<-` PEG notation compiled to C via Ian Piumarta's `peg` generator, while `test.c` provides an in-memory `YY_INPUT` stream and verifies both valid and invalid inputs against `yyparse()`.
- `01-sexp-grammar` uses negative lookahead (`!IdentContinue`) on keywords (`let`, `call`, `neg`) and `!Digit` checks so identifiers such as `letter` or `negative` are never misparsed as keywords.
- `02-json-grammar` enforces RFC 8259 numeric constraints (`'0' !Digit` rejecting leading zeros such as `[01]`), strict control-character exclusion, and full EOF anchoring (`!.`).

## Trade-offs

- Unified scannerless grammars eliminate lexer-parser feedback hacks and ambiguity conflicts such as dangling-else.
- Direct left recursion does not terminate in standard recursive-descent PEG parsers, and naive backtracking without packrat memoization can degrade to exponential time on adversarial grammars.
