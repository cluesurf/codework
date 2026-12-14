# AttaLambda

Explore how much of a practical language with exact rationals, persistent maps, file I/O, and networking can lower cleanly to variables, single-argument lambdas, and application. Built as a #lang over lazy Racket with one explicit host effect boundary, exact fraction arithmetic, and optional static Hindley-Milner or simple type checking via --check.

## Implementation notes

- Upstream public repository: [kserrec/attalambda](https://github.com/kserrec/attalambda).
- AttaLambda expands ordinary Lisp-shaped expressions into pure untyped lambda calculus hosted on lazy Racket CS, with effects crossing an explicit `host` boundary.
- Optional `--check=hm` and `--check=simple` modes statically check programs without annotations.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Minimal lambda-calculus lowering, exact rational arithmetic, and persistent maps make semantics clean and auditable.
- Prebuilt archives currently support Linux x86-64 only and prioritize foundational simplicity over compute benchmarks.
