# Idris 2

Idris 2 is a purely functional programming language with full dependent types based on Quantitative Type Theory.

## Implementation notes

- Compiled to native executables via the default `idris2` compiler using only the `base` standard library.
- Uses `Data.Buffer` for dense byte and `Double` arrays in `02-prime-sieve`, `04-word-frequency`, `05-matrix-multiplication`, and `08-image-processing`.
- Uses `System.Concurrency` (`fork`, `Mutex`, `Channel`) and `popen` with `curl` for bounded concurrent HTTP requests and timeouts in `07-concurrent-tasks`.
