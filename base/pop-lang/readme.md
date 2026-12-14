# Pop

Pop is a strongly and statically typed compiled language inspired by Luau that preserves `end`-delimited blocks, local inference, closures, and coroutines while rejecting dynamic fallback types such as `any`. Records, classes, interfaces, tagged unions, namespaces, and collections are distinct native language concepts targeting LLVM, JIT, and interpreter backends.

## Implementation notes

- Upstream public repository: [poplanguage/pop](https://github.com/poplanguage/pop).
- `01-hello-world` adapts the upstream `examples/helloWorld.pop` and `examples/nativeMath.pop` syntax into `code.pop` and `test.pop`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Replacing Lua tables and metatables with native records, exhaustive tagged unions, and `Result<T, E>` errors enables predictable native execution without dynamic overhead.
- Breaking Lua compatibility removes drop-in Lua script reuse, and pre-1.0 release candidates currently publish Linux binaries only.
