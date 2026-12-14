# Mustache

Mustache is a logic-less template specification implemented across dozens of host languages. Templates contain only HTML-escaped variable tags (`{{name}}`), sections (`{{#section}}`), inverted sections (`{{^section}}`), and partials, keeping all formatting and boolean computation in the view model.

## Implementation notes

- `01-structured-document` uses `{{...}}` automatic HTML escaping for `<`, `>`, and `&` across the heading, bounds text, `{{#rows}}` aligned numeric columns, code snippet, and math formula.
- `02-component-or-theme` uses Mustache's paired section (`{{#hasRuns}}`) and inverted section (`{{^hasRuns}}`) alongside a `{{> statusBadge}}` partial to switch cleanly between populated and empty run lists without logic expressions or duplicated badge markup.
- `test.mjs` renders each `.mustache` file with `mustache` (`Mustache.render`), supplying both empty and populated views in benchmark 02 and asserting escaped HTML entities and section branches.

## Trade-offs

- Language-agnostic templates can be shared verbatim between backend services and browser clients without embedding host code.
- Because comparisons, formatting, and conditionals are disallowed inside templates, callers must precompute boolean flags and formatted numeric strings in view models.
