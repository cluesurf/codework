# Twig

Twig is a compiled PHP template engine used across Symfony and Drupal. Templates compile down to PHP classes with context-aware automatic HTML escaping, filter pipelines (`|number_format`), template inheritance, macros, and optional sandboxing.

## Implementation notes

- `01-structured-document` relies on Twig's default HTML auto-escaping for `<`, `>`, and `&`, formats aligned numeric table columns with `|number_format(0, '.', ',')`, and outputs `<pre><code>` and `<math>` blocks.
- `02-component-or-theme` declares a reusable `{% macro status_badge(status) %}` imported through `_self` and branches via `{% if runs is empty %}` and `{% else %}` for empty versus populated states cleanly without duplication.
- `test.php` loads `code.twig` through `\Twig\Loader\ArrayLoader` and `\Twig\Environment` with strict variables and HTML auto-escaping enabled, verifying rendered output on both empty and populated fixtures.

## Trade-offs

- Compilation to cached PHP classes, strict variable checks, and context-sensitive escaping provide strong runtime performance and XSS defense in PHP applications.
- Macros are scoped separately from template variables by default, requiring explicit arguments instead of ambient context lookups.
