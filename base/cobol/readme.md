# COBOL

GnuCOBOL implementation of the eight core `codework` benchmarks.

Each program compiles ahead of time with `cobc -x -O2` using free-format source directives (`>>SOURCE FORMAT IS FREE`), explicit `ALLOCATE` and `FREE` heap buffers, recursive subprograms (`IS RECURSIVE` with `LOCAL-STORAGE SECTION`) for tree and AST traversals, IEEE-754 `FLOAT-LONG` arithmetic, and direct POSIX C calls for binary file I/O and non-blocking `poll` sockets.
