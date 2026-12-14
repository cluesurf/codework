# ML

ML (Meta Language) is the strict, statically typed functional programming language introduced by Robin Milner at the University of Edinburgh, pioneering Hindley-Milner polymorphic type inference, algebraic datatypes, exhaustive pattern matching, first-class functions, and lexical exceptions. This suite targets Poly/ML (`polyc`), an open-source native-compiling ML implementation in the Edinburgh ML lineage with generational garbage collection and arbitrary-precision `LargeInt` arithmetic.

## Implementation notes

- Implements all eight shared benchmarks (`01-hello-world` through `08-image-processing`) using only the standard ML Basis Library with zero third-party packages.
- Each benchmark isolates pure definitions in `structure Code` inside `code.ml` and places the `fun main ()` CLI harness and `--iterations` loop in `test.ml`, combined into `{buildDirectory}/program.ml` and compiled to a native binary by `polyc`.
- `02-prime-sieve` uses a dense `Word8Array` flag buffer and `LargeInt` sums so totals remain exact beyond fixed-width integer bounds.
- `03-binary-trees` defines an algebraic `datatype tree = Leaf | Node of tree * tree` to exercise recursive allocation and garbage collection.
- `04-word-frequency` hashes lowercase ASCII byte runs into a chained `Array` of association buckets and sorts with a pure functional mergesort.
- `05-matrix-multiplication` and `08-image-processing` use flat mutable `real array` buffers and translate ML tilde minus signs (`~`) to ASCII `-`.
- `07-concurrent-tasks` drives non-blocking `INetSock.TCP` sockets via `OS.IO.poll` to honor bounded concurrency and per-job deadlines without external libraries.

## Trade-offs

Poly/ML produces standalone native executables quickly and keeps source code compact through algebraic types and type inference. Classic ML's standard Basis omits built-in hash maps and high-level HTTP clients, requiring explicit hash tables and non-blocking socket state machines for networking workloads.
