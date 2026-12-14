# JSONata

JSONata is a declarative, functional query and transformation language for JSON inspired by XPath 3.1. It provides path predicates, object grouping constructors, higher-order functions, lexical bindings, and recursive user-defined functions.

## Implementation notes

- Each `code.jsonata` contains a pure JSONata expression without host JavaScript logic.
- Each `test.mjs` loads `code.jsonata`, evaluates it through the `jsonata` library on Node.js against inline JSON fixtures, and prints deterministic JSON output.
- `02-group-aggregate` uses JSONata's native grouping syntax (`{language: [median_microseconds]}`), `$each`, `$average`, and a user-defined `$median` function.
- `03-join-or-traverse` uses a recursive breadth-first closure function `$expand` paired with lookup predicates against `machines` and `language_machines`.

## Trade-offs

- Expressive path syntax and lexical functions cover filtering, exact statistics, and graph reachability within one JSON-native expression.
- Implicit singleton unwrapping in path projections requires explicit array constructors (`[...]`) and `$map` to preserve consistent array outputs on single-element inputs.
