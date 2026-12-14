# reStructuredText

reStructuredText (reST) is a structured plain-text documentation markup language developed for Python's Docutils and Sphinx toolchains. It relies on indentation, explicit directives (`.. list-table::`, `.. code::`, `.. math::`), and custom inline roles (`.. role::`).

## Implementation notes

- `01-structured-document` uses a titled section, `.. list-table::` with explicit numeric column classes, automatic HTML entity escaping for `<`, `>`, and `&`, a `.. code::` block, and a `.. math::` directive.
- `02-component-or-theme` declares reusable inline badge roles (`status-pass`, `status-fail`, `status-empty`) and substitution definitions alongside a responsive light and dark token table and semantic `.. container::` blocks for populated and empty states.
- `test.py` compiles each `.rst` document through `docutils.core.publish_string` with `writer_name="html5"` and strict halt-on-error settings, verifying HTML output and escaped entities.

## Trade-offs

- Custom directives and inline roles give technical manuals strong semantic structure and extensibility inside Python documentation builds.
- Indentation sensitivity and punctuation-heavy directive rules have a steeper learning curve than Markdown for short documents.
