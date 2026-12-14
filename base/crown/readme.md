# Crown

Give developers and coding agents a small, zero-dependency systems language and malleable toolchain whose compiler, native x86-64 and ARM64 backends, linker, and quality checkers are written in Crown itself. Replaces external compiler frameworks like LLVM with an ~88k-line self-hosted compiler, backend, and native PE/Mach-O/ELF linker built around explicit ownership (take, move, loan read/write) and integrated complexity and coverage gates.

## Implementation notes

- Upstream public repository: [MashDevel/crown-lang](https://github.com/MashDevel/crown-lang).
- Crown is a ~88k-line self-hosted systems toolchain with its own x86-64 and ARM64 backends and native PE, Mach-O, and ELF linker.
- Memory management relies on explicit `take`, `move`, and scoped `loan read` / `loan write` blocks with built-in formatting, linting, and coverage tools.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Zero external compiler dependencies make the entire language, optimizer, and linker auditable and malleable.
- Early v0.1.0 maturity means language syntax, ABI, and backend optimizations are still evolving.
