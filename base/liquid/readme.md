# Liquid

Liquid is a sandboxed template language originally created in Ruby for untrusted user-authored themes and static site generators. Templates expose only whitelisted objects, tags, and filter pipelines, preventing arbitrary host-language code execution.

## Implementation notes

- `01-structured-document` applies Liquid's explicit `| escape` filter to headings, bounds strings containing `<`, `>`, and `&`, table cells, code blocks, and math formulas while rendering right-aligned numeric columns.
- `02-component-or-theme` branches on `{% if runs.size == 0 %}` and `{% else %}` with `{% case run.status %}` to normalize status badge output across populated and empty lists without repeating row markup.
- `test.rb` parses each `.liquid` template with `Liquid::Template.parse`, renders populated and empty string-keyed hashes in strict mode, and verifies escaped HTML and conditional state output.

## Trade-offs

- Strict sandboxing makes Liquid safe to evaluate user-submitted templates on multi-tenant platforms.
- Liquid does not auto-escape HTML outputs by default and omits general expressions or local macros, requiring explicit `| escape` filters and host-provided drops for complex formatting.
