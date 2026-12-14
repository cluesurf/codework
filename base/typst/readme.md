# Typst

Typst is a compiled markup and typesetting language written in Rust with first-class scripting, dictionaries, pure functions, and incremental layout. Documents compile directly to PDF, SVG, or PNG from a single binary without external macro packages.

## Implementation notes

- `01-structured-document` uses `#table` with per-column alignment `(left, right, right, left)`, escaped characters (`\<`, `\>`, `\&`), fenced code blocks, and native display math (`$ T(n) = O(n log log n) $`).
- `02-component-or-theme` stores light and dark design tokens in a single `themes` dictionary and passes the selected palette to reusable `status-badge` and `benchmark-run-list` functions that branch cleanly on `runs.len() == 0`.
- `test.sh` compiles each `.typ` file via `typst compile` into `{buildDirectory}/output.pdf` and verifies a non-empty PDF artifact.

## Trade-offs

- Fast single-pass incremental compilation and structured scripting remove most macro-expansion pitfalls found in TeX.
- Academic publisher submission templates and legacy citation ecosystems remain smaller than LaTeX.
