# Stylus

Stylus is a Node.js stylesheet preprocessor with optional braces, colons, and semicolons alongside first-class hashes, mixins, dynamic property interpolation, and iteration. It compiles `.styl` files into standard CSS.

## Implementation notes

- `01-structured-document` uses indentation-based nesting, a `tabular-column()` mixin for right-aligned numeric columns, escaped CSS string characters (`\003c`, `\003e`, `\0026`), and shared code and math block styling.
- `02-component-or-theme` stores light and dark palettes in Stylus hashes and uses a single `emit-tokens(palette)` mixin with dynamic `{'--' + token-name}` property interpolation across `:root`, `@media (prefers-color-scheme: dark)`, and `[data-theme="dark"]`, plus a `for` loop generating status badge rules.
- `test.sh` compiles each `.styl` source with `stylus` into `{buildDirectory}/code.css` and verifies the emitted CSS output.

## Trade-offs

- Flexible punctuation and programmable hashes allow compact design-token generators.
- Optional syntax rules can produce parsing ambiguities with newer CSS syntax such as custom properties or `@layer` unless written carefully.
