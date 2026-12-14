# Handlebars

Handlebars is a compiled superset of Mustache that adds block helpers (`#each`, `#if`, `else`), inline partials (`{{#*inline}}`), nested path lookups, and custom registered helpers while preserving automatic HTML escaping on `{{...}}` expressions.

## Implementation notes

- `01-structured-document` uses `{{#each rows}}`, automatic HTML escaping for `<`, `>`, and `&`, right-aligned numeric table columns, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` declares a local inline partial `{{#*inline "statusBadge"}}` and combines `{{#if runs.length}}` with `{{else}}` to render populated and empty lists cleanly without repeating badge markup.
- `test.mjs` precompiles each `.hbs` template via `Handlebars.compile` and verifies escaped HTML entities and conditional state output across empty and populated fixtures.

## Trade-offs

- Compiled JavaScript render functions, built-in `else` blocks, and inline partials eliminate much of Mustache's view-model boilerplate while staying close to HTML.
- Complex conditional comparisons still require registering custom block helpers in the host environment rather than writing inline boolean expressions.
