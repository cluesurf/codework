# BNF

Backus-Naur Form is the classical context-free grammar notation introduced for ALGOL 60. Productions bind angle-bracketed nonterminals with `::=`, separate alternatives with `|`, and express all repetition and optionality strictly through recursive rules and explicit empty or split alternatives.

## Implementation notes

- Each `code.bnf` stays strictly within classical BNF without Extended BNF grouping, optional brackets, or Kleene repetition operators.
- `01-sexp-grammar` specifies the Benchmark 06 S-expression syntax (`let`, `call`, `neg`, binary `+`, `-`, `*`, `/`, floating-point numbers, identifiers, and `#` comments) using recursive `<digits>`, `<identifier-tail>`, and `<argument-list>` productions.
- `02-json-grammar` encodes RFC 8259 JSON values, objects, arrays, escape sequences, and strict leading-zero-free numbers through recursive rules.
- Each `test.sh` checks that every production conforms to `<nonterminal> ::= ...`, verifies that every referenced nonterminal has a matching definition, and confirms the start symbol is present.

## Trade-offs

- Restricting the metalanguage to `::=`, `|`, nonterminals, and terminals makes formal derivation trees and Chomsky normal form conversions straightforward.
- Expressing optional clauses, character ranges, and zero-or-more lists requires extra helper nonterminals compared with EBNF or ABNF.
