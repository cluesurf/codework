# Jinja

Jinja (Jinja2) is a compiled Python template engine featuring template inheritance, macros, filter pipelines, automatic HTML escaping, and an optional sandboxed execution environment.

## Implementation notes

- `01-structured-document` uses Jinja auto-escaping on `{{ ... }}` interpolations for `<`, `>`, and `&`, formatted numeric columns via `"{:,}".format(...)`, and `<pre><code>` plus `<math>` blocks.
- `02-component-or-theme` defines a reusable `{% macro status_badge(status) %}` helper and combines it with Jinja's `{% for run in runs %} ... {% else %}` loop branch to render populated and empty states cleanly without duplication.
- `test.py` compiles each `.j2` template with `jinja2.Environment(autoescape=True)` and verifies rendered HTML output across empty and populated fixtures.

## Trade-offs

- Macros, template inheritance, and built-in `{% for %} ... {% else %}` blocks keep complex server-rendered HTML concise and maintainable.
- Undefined variable behavior and whitespace trimming require consistent environment settings across callers.
