# mq

Slice, filter, map, and rewrite Markdown documents from the command line or embedded Rust pipelines for documentation tooling and LLM prompt workflows. Combines jq-style streaming pipe expressions and Markdown AST selectors (.h, .code, .list) with user-defined functions, pattern matching, an LSP server, and a dedicated debugger.

## Implementation notes

- Upstream public repository: [harehare/mq](https://github.com/harehare/mq).
- mq is implemented in Rust and ships a CLI (`mq`), interactive REPL, LSP server, debugger (`mq-dbg`), and embeddable `mq-lang` crate.
- Programs operate as jq-like pipelines over parsed Markdown AST nodes.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- First-class Markdown node selectors eliminate brittle regex scripts for documentation and LLM workflows.
- The DSL is tailored to document transformation rather than general-purpose systems work.
