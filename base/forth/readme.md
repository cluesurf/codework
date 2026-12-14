# Forth

Gforth implementation of the eight core `codework` benchmarks.

Forth is a stack-based, concatenative language with explicit data and return stacks, direct manual heap allocation (`allocate` and `free`), and minimal runtime overhead. All benchmarks target standard ANS Forth with Gforth file, floating-point, and C library bindings (`c-library`) for POSIX non-blocking sockets in `07-concurrent-tasks`.
