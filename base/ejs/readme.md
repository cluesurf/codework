# EJS

EJS (Embedded JavaScript) is a server-side template language for Node.js that embeds plain JavaScript control flow (`<% ... %>`) and HTML-escaped output tags (`<%= ... %>`) inside HTML or text documents.

## Implementation notes

- `01-structured-document` uses `<%= ... %>` automatic HTML escaping for `<`, `>`, and `&` across the heading, bounds summary, right-aligned numeric rows, code block, and math formula.
- `02-component-or-theme` branches with `<% if (runs.length === 0) { %>` and `<% } else { %>` to render empty and populated states with a shared status badge structure and `data-theme` binding.
- `test.mjs` compiles each `.ejs` template via `ejs.compile`, renders deterministic fixtures (including empty and populated cases in benchmark 02), and asserts exact HTML escaping and branch output.

## Trade-offs

- Plain JavaScript syntax removes the need to learn custom template filters or loop constructs, and `<%= ... %>` escapes HTML entities automatically.
- Direct JavaScript execution inside templates makes untrusted user templates unsafe without external sandboxing.
