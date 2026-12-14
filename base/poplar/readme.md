# Poplar

Poplar is a domain-specific programming language by Jordan Baron implemented in Nim that compiles structured indentation-based source code and embedded JSON data blocks into Minecraft Java Edition datapacks.

## Implementation notes

- Upstream public repository: [poplar-mc/poplar](https://github.com/poplar-mc/poplar).
- Embeds Minecraft metadata from `mcmeta`, ships a built-in language server (`poplar lsp`), and verifies generated packs on real Minecraft servers via `nimble e2e`.
- Standard library modules under `std/` are MIT-0 licensed while the compiler itself is MIT licensed.

## Trade-offs

- Replaces hand-authored mcfunction files and boilerplate JSON with readable control flow, expressions, and scoreboard/NBT helpers.
- Execution semantics remain strictly tied to Minecraft Java Edition datapacks rather than standalone native or VM targets.
