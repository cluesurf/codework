# TSRX

TSRX (TypeScript Render Extensions) is a TypeScript language extension created by Dominic Gannaway for authoring declarative UI components in `.tsrx` files. It parses lexical statement containers (`@{ ... }`), template control-flow directives (`@if`, `@for`, `@switch`, `@try`), and sibling-scoped `<style>` blocks into one framework-neutral AST compiled to React, Preact, Solid, Vue, Hono, Ripple, and Octane.

## Implementation notes

- Upstream public repository: [tsrx-org/tsrx](https://github.com/tsrx-org/tsrx).
- Because `.tsrx` compiles UI components through target compiler plugins rather than standalone stdout CLI programs, `01-hello-world` uses the upstream README `TodoList` component and `packages/storybook-examples/hono/Counter.tsrx`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- One framework-neutral UI syntax with compile-time platform guards reduces lock-in across JavaScript UI runtimes while keeping full TypeScript editor support.
- Active beta tooling requires bundler integrations and target-specific compiler packages rather than direct browser or standalone execution.
