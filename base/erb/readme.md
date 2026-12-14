# ERB

ERB (Embedded Ruby) is Ruby's standard-library template language that embeds Ruby control flow (`<% ... %>`) and output expressions (`<%= ... %>`) inside plain text or HTML. Standalone ERB requires explicit escaping via `ERB::Util.html_escape` (`h`), whereas Rails adds automatic HTML-safe buffering.

## Implementation notes

- `01-structured-document` uses `ERB::Util.html_escape` (`h`) to escape `<`, `>`, and `&` in headings, bounds text, table rows, and code blocks while rendering right-aligned numeric table columns and a `<math>` formula block.
- `02-component-or-theme` branches with `<% if runs.empty? %>` and `<% else %>` to switch cleanly between empty and populated run lists with a shared status badge markup structure.
- `test.rb` runs solely on Ruby's built-in `erb` standard library (`ERB.new(source, trim_mode: "-")`), rendering both fixtures and verifying escaped entities and conditional states.

## Trade-offs

- Shipping inside the Ruby standard library eliminates external dependencies and gives templates full access to Ruby methods and formatting helpers.
- Standalone ERB does not auto-escape `<%= ... %>` by default, so templates must invoke `html_escape` explicitly or run inside an auto-escaping wrapper such as Erubi.
