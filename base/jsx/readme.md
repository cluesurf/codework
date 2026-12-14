# JSX

JSX (JavaScript XML) is a syntax extension to JavaScript that embeds declarative element trees inside expressions and transpiles them into runtime factory calls (such as `react/jsx-runtime`). It unifies component composition, data iteration, and automatic HTML text escaping in one language.

## Implementation notes

- `01-structured-document` exports a pure `BenchmarkSummaryCard` component that maps benchmark rows into right-aligned tabular numeric table cells, automatically escapes `<`, `>`, and `&` in text children, and renders both `<pre><code>` and `<math>` blocks.
- `02-component-or-theme` exports reusable `StatusBadge` and `BenchmarkRunPanel` components using conditional rendering (`runs.length === 0`) for empty versus populated states and a `data-theme` attribute without duplicating list or badge markup.
- `test.mjs` transpiles `code.jsx` with `esbuild` into `{buildDirectory}/component.mjs`, renders it via `react-dom/server` (`renderToStaticMarkup`), and verifies the resulting HTML string.

## Trade-offs

- Full JavaScript expressions for mapping, filtering, and composition avoid separate template mini-languages and escape text nodes safely by default.
- JSX cannot execute directly in browsers or Node.js without a transpilation step, and without TypeScript prop shapes are checked only at runtime.
