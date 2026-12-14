# AsciiDoc

AsciiDoc is a semantic technical documentation markup language standardized through the Eclipse AsciiDoc Working Group and implemented primarily by Asciidoctor. It supports native attributes, conditional preprocessor directives, aligned tables, source listings, and STEM mathematical blocks.

## Implementation notes

- `01-structured-document` uses `[cols="<,>,>,<",options="header"]` for left-aligned text and right-aligned numeric columns, automatic HTML entity escaping for `<`, `>`, and `&`, a `[source,rust]` listing block, and a `[stem]` complexity block.
- `02-component-or-theme` uses document attributes and `ifeval::` plus `ifdef::` directives so a single template switches between light and dark design tokens and between empty and populated run lists without repeating markup.
- `test.sh` renders each `.adoc` file with `asciidoctor` into `{buildDirectory}` and checks the generated HTML for table alignment classes, escaped entities, and conditional branches.

## Trade-offs

- Built-in attributes, includes, admonitions, and column alignment specifications handle book-length technical documentation natively without plugins.
- Directive syntax is denser than CommonMark, and browser-side previews require running Asciidoctor or a compatible converter.
