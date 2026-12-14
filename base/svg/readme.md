# SVG

SVG (Scalable Vector Graphics) is a W3C XML-based vector graphics format rendered directly by browsers and vector layout engines. It pairs coordinate-based geometric primitives and text layout with CSS custom properties, media queries, and reusable `<defs>` symbols.

## Implementation notes

- `01-structured-document` renders the benchmark summary card as standalone vector geometry with right-aligned numeric columns (`text-anchor="end"`), `tabular-nums`, XML-escaped `<`, `>`, and `&` entities (`&lt;`, `&gt;`, `&amp;`), and a monospace code and complexity block.
- `02-component-or-theme` combines `:root` light tokens, `@media (prefers-color-scheme: dark)` overrides, a responsive `@media (max-width: 520px)` rule, and a single reusable `<rect>` badge symbol inside `<defs>` instantiated via `<use>` across populated and empty states.
- `test.sh` checks XML well-formedness and queries SVG elements and attributes using `xmllint`.

## Trade-offs

- Resolution independence, DOM inspectability, and CSS variable styling work natively in every modern browser.
- SVG lacks automatic text wrapping and table flow layout, so column coordinates and row spacing must be positioned explicitly.
