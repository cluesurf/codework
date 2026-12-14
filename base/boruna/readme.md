# Boruna

Boruna is a Rust-implemented language and bytecode VM for deterministic, capability-safe AI workflow orchestration. Workflow steps are authored in `.ax` files with explicit `!{...}` effect sets enforced by the VM gateway, human-in-the-loop approval primitives, a 10-tool MCP server, and Merkle hash-chained evidence bundles enabling bit-identical replay.

## Implementation notes

- Upstream public repository: [escapeboy/boruna](https://github.com/escapeboy/boruna).
- `01-hello-world` supplies starter `.ax` functions in `code.ax` and `test.ax` matching Boruna's `fn ... -> Type` syntax.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- VM-enforced capability policies and tamper-evident replay bundles address auditability requirements for regulated agent systems.
- Execution targets a custom workflow VM at v0.2 with a small external ecosystem.
