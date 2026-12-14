# Visual Basic

Visual Basic (classic Visual Basic 6.0) is a COM-based, single-threaded procedural and object language targeting native 32-bit Windows executables or p-code via the Visual Basic 6 compiler (`vb6 /make`). It uses deterministic COM reference counting, explicit variable declarations (`Option Explicit`), fixed and dynamic arrays, `Collection` objects, and `.vbp` project manifests.

## Implementation notes

- Implements six applicable shared benchmarks (`01-hello-world` through `06-expression-evaluator`) using pure Visual Basic 6 modules (`Code` in `code.bas`, `TestHarness` in `test.bas`) wired together in `program.vbp`.
- `test.bas` parses positional CLI arguments and `--iterations` from `Command$()` and writes exact lines to standard output through the standard Win32 `GetStdHandle` and `WriteFile` declarations.
- `02-prime-sieve` uses a contiguous `Byte()` flag array and 96-bit `Decimal` (`CDec`) accumulation so prime sums past 32-bit signed `Long` bounds remain exact.
- `03-binary-trees` allocates `Collection` nodes recursively to exercise deterministic COM reference counting.
- `04-word-frequency` reads raw file bytes via `Open ... For Binary Access Read`, indexes lowercase ASCII words through a keyed `Collection`, and sorts parallel arrays with quicksort using `vbBinaryCompare`.
- `05-matrix-multiplication` multiplies flat row-major `Double()` buffers in `i-k-j` order and formats invariant 6-decimal numbers via a locale-independent formatter.
- `06-expression-evaluator` implements a recursive-descent S-expression parser and lexical scope evaluator reporting all five structured error tags cleanly.

## Omitted benchmarks and trade-offs

`07-concurrent-tasks` and `08-image-processing` are omitted because classic Visual Basic 6 runs in a single-threaded COM apartment without built-in concurrent HTTP pools or cross-platform POSIX toolchains. Compilation requires the legacy 32-bit Windows VB6 toolchain, and VB6 lacks 64-bit native integer types outside `Currency` and `Variant` `Decimal`.
