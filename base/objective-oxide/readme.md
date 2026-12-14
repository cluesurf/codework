# Objective Oxide

Objective Oxide is an experimental programming language by Barrett Breshears combining Objective-C-style bracket message sends, classes, and protocols with ownership, borrowing, and a self-hosting compiler.

## Implementation notes

- Upstream public repository: [barrettbreshears/ObjectiveOxide](https://github.com/barrettbreshears/ObjectiveOxide) and project hub [computeflock.com/p/objective-oxide/overview](https://computeflock.com/p/objective-oxide/overview).
- Uses a Rust bootstrap engine (`oox`) with interpreter, bytecode VM, LSP server (`oox lsp --stdio`), and self-bootstrap verification against `compiler/ooxc.oox`.
- Licensed under MIT.

## Trade-offs

- Brings readable labeled Objective-C messaging together with explicit ownership without a global garbage collector.
- Still pre-production while removing the temporary Rust bootstrap engine for standalone native Linux and macOS releases.
