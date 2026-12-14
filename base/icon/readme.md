# Icon

Icon is a dynamically typed, garbage-collected imperative language created by Ralph E. Griswold at the University of Arizona. It generalizes SNOBOL's pattern failure semantics into goal-directed expression evaluation, built-in generators, string scanning (`?`), arbitrary-precision integers, and native associative tables.

## Implementation notes

- Compiled to standalone bytecode executables with `icont -s -o {artifact} {source} {code}`, keeping pure procedures in `code.icn` and CLI parsing (`main(args)`), `--iterations` looping, file I/O, and formatting in `test.icn`.
- `02-prime-sieve` uses a 1-indexed `list(limit + 1, 1)` flag buffer and relies on Icon's built-in arbitrary-precision integer arithmetic for exact prime sums.
- `03-word-frequency` scans ASCII words idiomatically with `content ? while tab(upto(&letters)) do ...`, lowercases via `map(word, &ucase, &lcase)`, counts into a native `table(0)`, and sorts deterministically with mergesort.
- `04-matrix-multiplication` uses dense row-major IEEE-754 `real` lists in `i-k-j` order and exact 6-decimal formatting.

## Trade-offs

- String scanning, built-in tables, and arbitrary-precision integers make text and integer algorithms compact and expressive.
- Interpreted bytecode execution and boxed dynamic values keep dense floating-point throughput behind ahead-of-time native compilers.
