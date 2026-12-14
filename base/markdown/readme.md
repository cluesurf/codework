# Markdown

Markdown is a lightweight plain-text markup language standardized by CommonMark and extended by GitHub Flavored Markdown (GFM) for tables, strikethrough, and task lists. It compiles directly to HTML with minimal punctuation syntax.

## Implementation notes

- `01-structured-document` uses GFM pipe-table column alignment markers (`:---` and `---:`), backslash-escaped special characters (`\<`, `\>`, `\&`), a fenced `rust` code block, and a fenced `math` block.
- `02-component-or-theme` represents light and dark responsive design tokens and populated versus empty run status views using GFM tables, badge formatting, and reference-style definitions to avoid repeating metadata.
- `test.sh` compiles both documents through `cmark-gfm` with the `table` extension enabled and checks the generated HTML output for alignment attributes, escaped entities, and semantic elements.

## Trade-offs

- Source files stay readable in plain text and parse quickly with deterministic CommonMark grammars.
- Standard Markdown omits conditionals, variables, and native component composition, so interactive UI logic requires extensions such as MDX or a host template engine.
