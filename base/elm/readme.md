# Elm

Elm is a pure, statically typed functional programming language that compiles to JavaScript for browser user interfaces. It enforces immutable values, exhaustive pattern matching over custom algebraic types, automatic HTML escaping, and unidirectional state transitions through The Elm Architecture without runtime exceptions.

## Implementation notes

- Implements both Markup, Style, and UI Template domain pack benchmarks (`01-structured-document`, `02-component-or-theme`) using pure Elm algebraic models and deterministic HTML string rendering in `Code.elm` verified via `elm-test` in `Test.elm`.
- `01-structured-document` escapes `<`, `>`, `&`, and quotes explicitly, aligns numeric columns, and renders a benchmark summary card with code and math blocks from typed records.
- `02-component-or-theme` models `Theme` (`Light | Dark`), `RunStatus` (`Pass | Fail | Empty`), and `Msg` updates cleanly without duplicated markup across empty and populated states.

## Omitted benchmarks and trade-offs

The general-purpose POSIX CLI suite (`01-hello-world` through `08-image-processing`) is omitted because Elm intentionally excludes direct filesystem, stdin/stdout, socket, and synchronous JavaScript FFI bindings in favor of sandboxed browser programs and typed message ports.
