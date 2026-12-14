# ABNF

Augmented Backus-Naur Form (RFC 5234) is the IETF grammar notation used to specify internet protocols and wire formats including HTTP, URI, SMTP, and JSON (RFC 8259). It provides explicit byte and Unicode code-point ranges (`%x20-21`, `%x5D-10FFFF`), bounded repetition (`1*DIGIT`, `4HEXDIG`), slash-separated alternation (`/`), incremental alternatives (`=/`), and built-in base rules (`ALPHA`, `DIGIT`, `HEXDIG`, `SP`, `HTAB`, `CR`, `LF`).

## Implementation notes

- Each `code.abnf` adheres strictly to RFC 5234, encoding case-sensitive keywords and JSON literals with exact hexadecimal octet sequences (`%x74.72.75.65` for `true`, `%x6c.65.74` for `let`) because double-quoted strings in RFC 5234 are case-insensitive.
- `01-sexp-grammar` defines the Benchmark 06 S-expression syntax over RFC 5234 base rules.
- `02-json-grammar` follows the official RFC 8259 ABNF grammar for JSON values, objects, arrays, UTF-8 unescaped ranges, four-hex-digit `\u` escapes, and numbers.
- Each `test.sh` validates the grammar with `bap -i` (Bill's ABNF Parser).

## Trade-offs

- Explicit octet and code-point ranges eliminate ambiguity in network protocol specifications where ASCII case and byte values matter.
- Because unprefixed double-quoted strings match case-insensitively under RFC 5234, case-sensitive programming language keywords require hex sequences or RFC 7405 `%s` prefixes.
