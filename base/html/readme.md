# HTML

HTML (HyperText Markup Language) is the WHATWG Living Standard document markup language for web browsers. It models structured text, tables, embedded math, forms, and interactive elements as a tree parsed into the Document Object Model.

## Implementation notes

- `01-structured-document` uses semantic HTML5 elements (`<article>`, `<table>`, `<colgroup>`, `<pre>`, `<code>`, and inline `<math>`) with named character references (`&lt;`, `&gt;`, `&amp;`) for special characters and tabular right-aligned numeric columns.
- `02-component-or-theme` declares light and dark responsive CSS custom properties inside a single `<style>` block (`prefers-color-scheme: dark` and `[data-theme="dark"]`) alongside reusable `<template>` markup and populated versus empty state sections with status badges.
- `test.mjs` validates document structure, balanced element tags, entity escaping, numeric column alignment hooks, and theme token declarations without external packages.

## Trade-offs

- Native browser parsing, accessibility landmarks, and embedded MathML and SVG support make HTML universally portable across user agents.
- Static HTML has no native templating, loops, or conditional branching, so dynamic list rendering requires either server-side templates or client-side scripting.
