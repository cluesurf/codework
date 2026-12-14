# c6

c6 is a self-hosting C extension language and compiler (`c6c`) targeting native x86-64, C99, and LLVM IR. Files ending in `.c6` enable `defer`/`errdefer` cleanup, `T!error` propagation with `try`/`catch`, modules, fat-pointer interfaces, slices, tuples, closures, stackless coroutines, monomorphized `@` generics, and reference-counted `@T` pointers while `.c` files remain plain C.

## Implementation notes

- Upstream public repository: [c6lang/c6](https://github.com/c6lang/c6).
- `code.c6` contains the `save` function from the upstream README demonstrating `int!error`, `defer`, and `errdefer`. `test.c6` provides a minimal `.c6` entry program executed via `c6c -run`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Activating extensions strictly by `.c6` suffix preserves existing C files unchanged and lets `c6c` bootstrap itself to a byte-identical fixpoint.
- Retaining manual C memory alongside optional reference-counted `@T` pointers leaves raw C pointer safety up to the developer, and prebuilt release packages currently focus on Linux x86-64.
