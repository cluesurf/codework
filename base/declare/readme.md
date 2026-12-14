# Declare

Declare is a statically typed reactive domain-specific language for user interfaces designed to fit inside both a human head and an LLM context window. Programs combine square-bracket view trees for layout and attributes with curly-brace TypeScript expressions and handlers that update reactively without virtual DOM diffing or hooks.

## Implementation notes

- Upstream public repository: [davidtemkin/declarelang](https://github.com/davidtemkin/declarelang).
- The compiler runs in both browsers and Node.js, rendering one view tree to DOM or canvas with experimental WebGPU worker and native macOS targets.
- The `01-hello-world` files stage the reactive click-counter program directly from the upstream README for maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- First-class layout attributes, springs, and reversible states let the compiler verify interface structure ahead of time with targeted diagnostics.
- The language focuses strictly on UI view trees backed by TypeScript logic while non-browser renderers remain experimental.
