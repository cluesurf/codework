# Stata

Stata is a command-oriented statistical and econometrics language operating on a single primary in-memory dataset alongside Mata, a compiled C-like matrix language embedded directly inside the Stata runtime.

## Implementation notes

- `01-prime-sieve` and `02-matrix-multiplication` implement pure Mata functions in `code.do` because Mata provides typed dense matrices and compiled array loops without row-buffer overhead.
- `03-group-summary` defines a Stata `program define group_summary` routine in `code.do` using `collapse` (`count`, `mean`, `median`, `sd`) sorted by category.
- Each `test.do` loads `code.do` with `quietly do "code.do"`, runs deterministic verification cases, checks invariants via `assert`, and prints formatted results with `display`.

## Trade-offs

- Tight econometric defaults, concise command pipelines, and compiled Mata matrix math yield clean reproducible scripts, while single-frame dataset ergonomics and proprietary licensing constrain multi-table general scripting.
