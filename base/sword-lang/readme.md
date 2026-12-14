# Sword

Sword is a compiled systems language written in C++ targeting LLVM that combines Go-style syntax with Zig-style explicit `Allocator` parameters, immutable-by-default bindings, error unions, and compile-time data-race rejection. Spawned tasks live inside lexical `scope` blocks over statically partitioned slices, and `shield test -sim` explores task interleavings deterministically.

## Implementation notes

- Upstream public repository: [swordlang/sword](https://github.com/swordlang/sword).
- `01-hello-world` adapts the upstream README `std/io` example (`import "std/io"`, `func main() !int`, `try io.Printf(...)`) into `code.sword` and `test.sword`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Requiring explicit allocators and lexically scoped task joins makes heap allocation and shared-memory concurrency visible in function signatures.
- Releases currently require building `shield` and `swordls` from C++ and LLVM source, with package management and self-hosting still planned.
