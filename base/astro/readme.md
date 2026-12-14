# Astro

Astro (`.astro`) is a server-first component language with a TypeScript frontmatter fence (`---`) followed by JSX-like HTML templates and scoped `<style>` blocks. Components compile via `@astrojs/compiler` to static or streaming server HTML with zero client JavaScript by default.

## Implementation notes

- `01-structured-document` declares typed `Props` inside the frontmatter fence and renders a benchmark summary table with right-aligned `tabular-nums` cells, automatic HTML escaping for `<`, `>`, and `&`, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` switches between empty and populated run lists with a single status badge structure and defines scoped light and dark responsive CSS custom properties without duplicating component rules.
- `test.mjs` transforms each `.astro` file through `@astrojs/compiler` (`transform`) and verifies zero error diagnostics and compiled template and style output.

## Trade-offs

- Default zero-JavaScript HTML output and native scoped styling fit content-heavy pages and benchmark dashboards cleanly.
- Client-side interactivity requires explicit framework islands or `<script>` tags rather than reactive template bindings inside `.astro` files.
