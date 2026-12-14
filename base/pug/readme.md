# Pug

Pug (formerly Jade) is a whitespace-significant HTML template language for Node.js. It replaces closing tags with indentation, compiles templates into JavaScript functions, auto-escapes `=` buffered code expressions, and supports reusable `mixin` blocks.

## Implementation notes

- `01-structured-document` uses indentation-based element nesting, buffered `=` auto-escaping for `<`, `>`, and `&`, `each row in rows` over right-aligned numeric table columns, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` declares a reusable `mixin statusBadge(status)` and branches with `if runs.length === 0` and `else` to render empty and populated lists cleanly without duplicating badge markup.
- `test.mjs` compiles each `.pug` file through `pug.compileFile`, renders deterministic fixtures across empty and populated states, and asserts HTML escaping and branch output.

## Trade-offs

- Indentation syntax, CSS-like `.class` shorthand, and built-in mixins remove closing-tag boilerplate in server-rendered views.
- Significant whitespace prevents copying plain HTML snippets verbatim and couples templates to JavaScript expression semantics.
