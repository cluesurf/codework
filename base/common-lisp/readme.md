# Common Lisp

Common Lisp benchmark suite implemented for Steel Bank Common Lisp (`sbcl --script`).

## Notes

- Uses standard ANSI Common Lisp primitives plus built-in SBCL modules (`sb-bsd-sockets`, `sb-thread`, `sb-alien`) with zero external Quicklisp dependencies.
- Dense numerical buffers use typed `(simple-array double-float (*))` and bit arrays use `(simple-array bit (*))`.
