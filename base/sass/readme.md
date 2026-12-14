# Sass

Sass (indented `.sass` syntax) is the whitespace-significant stylesheet preprocessor syntax compiled by Dart Sass to standard CSS. It omits curly braces and semicolons in favor of indentation while sharing the full module system, maps, mixins, and `@each` loops with SCSS.

## Implementation notes

- `01-structured-document` uses indented nesting, `@mixin tabular-column` for right-aligned `tabular-nums` cells, escaped CSS string characters (`\003c`, `\003e`, `\0026`), and shared code and math block styling.
- `02-component-or-theme` defines light and dark design token maps once and emits CSS custom properties through a single `@mixin emit-tokens($palette)` invoked for `:root`, `@media (prefers-color-scheme: dark)`, and `[data-theme="dark"]`, plus an `@each` loop generating status badge rules.
- `test.sh` compiles each `.sass` file through `sass` into `{buildDirectory}/output.css` and verifies the emitted CSS rules and custom properties.

## Trade-offs

- Indented syntax reduces visual punctuation in large component stylesheets while supporting compile-time maps and mixins.
- Standard CSS cannot be pasted verbatim without stripping braces and semicolons, which makes SCSS more common in mixed teams.
