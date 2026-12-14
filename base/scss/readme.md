# SCSS

SCSS (Sassy CSS) is the CSS-superset syntax of Dart Sass. Any valid CSS stylesheet is valid SCSS, extended with lexical modules (`@use`), nested rules, maps, mixins, placeholders, and compile-time iteration.

## Implementation notes

- `01-structured-document` uses placeholder selectors (`%tabular-column`), nested selectors, escaped CSS string code points (`\003c`, `\003e`, `\0026`), and shared code and math block styling.
- `02-component-or-theme` stores light and dark design tokens in a nested `$themes` map accessed through `@use "sass:map"` and emits CSS custom properties via a single `@mixin emit-tokens($mode)` for `:root`, `@media (prefers-color-scheme: dark)`, and `[data-theme="dark"]`, alongside an `@each` status badge generator.
- `test.sh` compiles each `.scss` file with `sass --no-source-map` into `{buildDirectory}/output.css` and verifies the emitted CSS declarations.

## Trade-offs

- Full CSS compatibility lets teams adopt SCSS incrementally while generating repetitive token and variant selectors without hand-written duplication.
- Compile-time variables and maps cannot respond to runtime DOM state directly unless bridged to CSS custom properties.
