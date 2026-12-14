# EBNF

Extended Backus-Naur Form (ISO/IEC 14977) extends classical BNF with explicit concatenation (`,`), optional clauses (`[ ... ]`), zero-or-more repetition (`{ ... }`), grouping (`( ... )`), exception (`-`), comments (`(* ... *)`), and explicit rule terminators.

## Implementation notes

- Each `code.ebnf` conforms to ISO/IEC 14977 syntax with comma-separated concatenation, square-bracket optionality, curly-brace repetition, and terminated productions.
- `01-sexp-grammar` expresses the Benchmark 06 S-expression language (`let`, `call`, `neg`, binary operators, numbers, identifiers, and whitespace) directly with `[ ... ]` and `{ ... }` instead of helper recursion rules.
- `02-json-grammar` models RFC 8259 JSON objects, arrays, strings with four-hex-digit `\u` escapes, and numbers with optional fraction and exponent clauses.
- Each `test.sh` validates ISO/IEC 14977 rule structure, checks balanced grouping/optional/repetition delimiters outside quoted strings, and verifies that every referenced meta-identifier is defined.

## Trade-offs

- Built-in optional and repetition constructs cut grammar boilerplate substantially compared with classical BNF while preserving exact context-free semantics.
- Multiple incompatible EBNF dialects exist across W3C, ISO/IEC 14977, and parser tools, so automated tooling requires declaring one specific syntax standard.
