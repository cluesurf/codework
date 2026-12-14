# Less

Less (Leaner Style Sheets) is a CSS-compatible stylesheet preprocessor implemented in JavaScript (`lessc`). It extends CSS with lazy-evaluated `@variables`, namespaced mixins, `each()` list iteration, and explicit string escaping (`~"..."`).

## Implementation notes

- `01-structured-document` uses `@variables`, a `.tabular-column()` mixin for right-aligned `tabular-nums` cells, escaped CSS string content (`\003c`, `\003e`, `\0026`), and nested table and code block selectors.
- `02-component-or-theme` encapsulates light and dark token sets inside a `#theme()` mixin namespace emitted into `:root`, `@media (prefers-color-scheme: dark)`, and `[data-theme="dark"]`, plus Less `each()` iteration generating status badge selectors without duplication.
- `test.sh` compiles each `.less` file through `lessc` into `{buildDirectory}/output.css` and asserts the generated CSS rules.

## Trade-offs

- Lazy variable evaluation allows theme overrides cleanly across imported component libraries without rigid import ordering.
- Modern CSS features and Dart Sass modules have reduced Less adoption for greenfield projects, though legacy enterprise design systems still rely on it.
