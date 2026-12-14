# D

D is a statically typed systems programming language with C-like performance, expressive compile-time metaprogramming, optional garbage collection, and built-in concurrency primitives.

## Toolchain

Benchmarks compile ahead-of-time with the LLVM D compiler (`ldc2 -O3 -release`) using only the D runtime and Phobos standard library.

## Implementation notes

- Memory allocation uses garbage-collected heap classes for `03-binary-trees` and contiguous slices for numerical buffers.
- Floating-point arrays in D default to `NaN` (`double.init`), so output matrices are explicitly zeroed before accumulation.
- Concurrency in `07-concurrent-tasks` and `08-image-processing` uses `core.thread.Thread`, `core.sync.mutex.Mutex`, and `std.socket` with zero external library dependencies.
