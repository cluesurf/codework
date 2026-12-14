# Kav

Kav is a purely functional systems programming language by shrub900 built around linear types, indexed types, existential packaging, and world-token I/O with no garbage collector.

## Implementation notes

- Upstream public repository: [srcdump.net/shrub/kav](https://srcdump.net/shrub/kav) (`https://srcdump.net/shrub/kav.git`).
- Compiler is written in C with an `re2c` lexer and emits QBE intermediate representation assembled and linked into native x86-64 Linux executables via `qbe`, `as`, and `ld`.
- Includes an interpreter and `-d` documentation flag.

## Trade-offs

- Combines ATS-inspired linear and indexed type safety with a tiny, fast C + QBE compiler pipeline.
- Early prototype currently limited to x86-64 Linux with an unfinished standard library and a custom ISC-style Good-not-Evil license.
