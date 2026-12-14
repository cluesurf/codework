# Whim

Whim is an experimental statically typed programming language inspired by PHP and Hack. Written in Rust with a bytecode VM and a standard library authored mostly in Whim, it preserves generic type arguments at runtime and adds value-based collections, pattern matching, enums, interfaces, and cooperative tasks.

## Implementation notes

- Upstream public repository: [carthage-software/whim](https://github.com/carthage-software/whim).
- Release archives ship for macOS (x86_64, AArch64), Linux (glibc and musl), FreeBSD, and Windows (x86_64 MSVC), along with a container image at `ghcr.io/carthage-software/whim`.
- The `01-hello-world` files use the upstream `tests/language/_process/hello-world.whim` program directly and await live toolchain verification in `cluesurf/codework`.

## Trade-offs

- Reified generics and value-based collections explore modern type-system ideas in a familiar PHP/Hack syntax with integrated formatting, bytecode disassembly, and LSP tooling.
- The maintainers explicitly mark Whim as an experimental research project not intended for production, with no compatibility promise and no pull requests accepted.
