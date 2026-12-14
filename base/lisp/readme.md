# Lisp

Lisp is a dynamically typed, homoiconic symbolic programming language built around S-expressions, cons cells, lexical closures, first-class functions, and garbage collection. This suite targets portable ANSI Lisp running on GNU CLISP (`clisp -q`), a compact bytecode compiler and interpreter with arbitrary-precision integers and zero external libraries.

## Implementation notes

- Implements seven core benchmarks (`01-hello-world` through `06-expression-evaluator` plus `08-image-processing`) using strictly portable ANSI Lisp primitives with no implementation-specific native FFI or threading packages.
- Each benchmark loads pure definitions from `code.lisp` inside `test.lisp` via `(load (merge-pathnames "code.lisp" *load-truename*))` and parses arguments from `ext:*args*`.
- `02-prime-sieve` uses a packed bit vector `(simple-array bit (*))`. `03-binary-trees` allocates classic cons-cell pairs (`cons`, `car`, `cdr`). `05-matrix-multiplication` and `08-image-processing` use dense `double-float` vectors and `(unsigned-byte 8)` binary streams.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` is omitted because portable ANSI Lisp and default GNU CLISP builds do not standardize multithreading or non-blocking HTTP client sockets without implementation-specific extensions. Bytecode execution in CLISP also runs slower than native Lisp compilers such as SBCL on tight floating-point loops.
