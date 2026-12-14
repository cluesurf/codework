# Haml

Haml (HTML Abstraction Markup Language) is a whitespace-significant Ruby template language that expresses HTML structure with `%tag`, `.class`, and `#id` selectors plus embedded Ruby control lines (`-`) and HTML-escaped output expressions (`=`).

## Implementation notes

- `01-structured-document` uses `%article.benchmark-card`, automatic HTML escaping on `=` expressions for `<`, `>`, and `&`, `- rows.each do |row|` with right-aligned numeric columns, and `%pre.benchmark-code` plus `%math` blocks.
- `02-component-or-theme` branches with `- if runs.empty?` and `- else` to switch between empty and populated run lists with a shared status badge markup structure and `data-theme` attribute.
- `test.rb` renders each `.haml` template through the `haml` gem (supporting both Haml 6 `Haml::Template` and Haml 5 `Haml::Engine`) with HTML escaping enabled and verifies output invariants.

## Trade-offs

- Indentation guarantees well-nested HTML tags and trims closing-tag noise across Ruby web templates.
- Significant indentation requires care around inline whitespace control (`<` and `>` modifiers) and prevents pasting raw HTML fragments directly.
