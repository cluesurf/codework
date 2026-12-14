# AILANG

AILANG is a Go-implemented purely functional language developed autonomously by AI agents under Mark Edmondson / Sunholo since September 2025. It pairs row-polymorphic Hindley-Milner type inference, algebraic data types, and strict recursion (no `for` or `while` loops) with five capability-carved effects (`IO`, `FS`, `Net`, `Clock`, `AI`) that must be both declared in signatures and granted at runtime with `--caps`.

## Implementation notes

- Upstream public repository: [sunholo-data/ailang](https://github.com/sunholo-data/ailang).
- `01-hello-world` follows the exact upstream `examples/hello_world.ail` syntax (`import std/io (println)` and `export func main() -> () ! {IO}`) with a pure `greeting` helper in `code.ail`.
- This is an emerging 2025 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Explicit capability carving, deterministic replay traces, and a hosted MCP server limit unintended side effects in agent-generated programs.
- Prohibiting loops requires recursive formulations for iterative workloads and adds runtime overhead compared to imperative systems languages.
