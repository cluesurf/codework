# Standard ML

Standard ML (SML'97) is a strict, statically typed functional language with Hindley-Milner type inference, algebraic datatypes, exhaustive pattern matching, and a parameterized module system. This suite targets MLton, a whole-program optimizing native compiler with generational garbage collection.

## Implementation notes

- All eight core benchmarks target the standard SML'97 Basis Library with zero third-party dependencies.
- Each benchmark isolates pure functions inside `structure Code` in `code.sml` and command-line parsing plus `--iterations` looping in `test.sml`, linked together via an MLB file generated in `{buildDirectory}`.
- `02-prime-sieve` uses a mutable `Word8Array` and 64-bit `Int64.int` sums. `03-binary-trees` uses an algebraic `datatype tree`. `05-matrix-multiplication` and `08-image-processing` use flat mutable `Real.real` (`f64`) arrays and normalize SML tilde minus signs (`~`) to ASCII `-`.
- `07-concurrent-tasks` uses Basis `INetSock.TCP` non-blocking sockets and `OS.IO.poll` to enforce bounded concurrency and per-job deadlines without external libraries.

## Trade-offs

Whole-program optimization in MLton produces fast native binaries with small resident footprints, at the cost of slower clean build times compared to separate-compilation toolchains. The SML'97 Basis Library lacks built-in hash maps and multithreaded HTTP clients, requiring explicit bucketed hash tables and socket state machines.
