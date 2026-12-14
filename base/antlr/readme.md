# ANTLR

ANTLR 4 (Another Tool for Language Recognition) generates adaptive ALL(*) top-down parsers and DFA lexers from combined or split `.g4` grammars across Java, C++, Python, TypeScript, Go, Rust, and C# targets. It supports direct left recursion in expression rules, labeled alternatives for typed visitors and listeners, and automatic error recovery.

## Implementation notes

- Each `code.g4` declares a standalone ANTLR 4 grammar (`grammar code;`) with explicit `EOF`-anchored start rules, labeled parser alternatives, and fragment-based lexer rules.
- `01-sexp-grammar` places keyword tokens (`LET`, `CALL`, `NEG`) before `IDENT` so maximal-munch tokenization keeps identifiers such as `letter` distinct from keywords while disambiguating unary `-` numbers from binary `-`.
- `02-json-grammar` encodes RFC 8259 strings, control-character exclusions (`~["\\\u0000-\u001F]`), four-hex-digit `\u` escapes, and leading-zero-free numbers directly in lexer fragments.
- Each `test.sh` runs `antlr4` to generate Java sources into `{buildDirectory}`, compiles them with `javac`, and checks both valid and invalid inputs through `org.antlr.v4.gui.TestRig`.

## Trade-offs

- ALL(*) prediction accepts a wide class of context-free grammars including direct left recursion without manual factoring, and generates listeners and visitors automatically.
- Generated parsers depend on the target language's ANTLR runtime library and carry higher memory and startup overhead than compact table-driven C parsers.
