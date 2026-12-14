# Svelte

Svelte is a compiled single-file UI component language that translates `.svelte` templates, reactive runes (`$props`, `$derived`), snippets, and scoped `<style>` blocks directly into minimal imperative DOM updates or server HTML string builders.

## Implementation notes

- `01-structured-document` uses Svelte 5 `$props()`, keyed `{#each rows as row (row.language)}` iteration, automatic HTML escaping of `<`, `>`, and `&` inside `{...}` expressions, right-aligned `tabular-nums` cells, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` uses a reusable `{#snippet statusBadge(status)}` block and Svelte's `{#each runs as run (run.language)} ... {:else}` empty-branch syntax paired with scoped light and dark CSS custom properties.
- `test.mjs` compiles each `.svelte` file for server rendering via `svelte/compiler` (`compile(source, { generate: "server" })`) and verifies the generated JavaScript and CSS output.

## Trade-offs

- Ahead-of-time compilation eliminates a virtual DOM diffing layer and ships scoped CSS and inline `{#snippet}` reuse directly inside the component grammar.
- Component syntax depends on Svelte's compiler version and introduces template block delimiters (`{#each}`, `{#snippet}`) outside standard JavaScript.
