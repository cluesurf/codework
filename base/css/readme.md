# CSS

CSS (Cascading Style Sheets) is the W3C declarative styling language evaluated natively by browser layout engines. Modern CSS provides custom properties, cascade layers, media and container queries, `:empty` state selectors, and native rule nesting without a build step.

## Implementation notes

- `01-structured-document` styles a structured benchmark summary card and table using `font-variant-numeric: tabular-nums`, right-aligned numeric columns, Unicode-escaped CSS content strings (`\003c`, `\003e`, `\0026`), and monospace code and math block formatting.
- `02-component-or-theme` defines light and dark responsive design tokens once using `light-dark()` fallback custom properties across `:root`, `@media (prefers-color-scheme: dark)`, `[data-theme="dark"]`, and `@media (min-width: 48rem)` while styling populated, empty (`:empty`), and status badge states without duplicating component declarations.
- `test.mjs` validates balanced braces, selector and media blocks, custom property declarations, and absence of duplicated component rules.

## Trade-offs

- Zero compilation latency and live dynamic cascade updates let themes switch immediately at runtime via custom properties.
- CSS lacks compile-time loops, maps, and static type checks on token names, which preprocessors such as Sass or Less provide ahead of delivery.
