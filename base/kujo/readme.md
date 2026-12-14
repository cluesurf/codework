# Kujo

Kujo is a Rust-implemented scripting language with a bytecode VM, deterministic AI request hashing and cassette record/replay, runtime `--untrusted` capability flags, and machine-readable CLI contracts for coding agents.

## Implementation notes

- Upstream public repository: [kujolang/kujo](https://github.com/kujolang/kujo).
- `01-hello-world` puts a pure `greeting()` function in `code.kujo` and prints `Hello, world!` in `test.kujo`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Built-in request hashing and strict cassette replay give AI integrations deterministic offline testing without custom mock wrappers.
- Capability checks operate at runtime rather than statically, and the project explicitly states Kujo is not an OS-level security sandbox.
