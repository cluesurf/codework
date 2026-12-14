# GraphQL

GraphQL is a statically typed API query language and schema system for requesting exact field projections, typed variables, fragments, and nested object graphs in a single document.

## Implementation notes

- Each `code.graphql` contains a pure GraphQL operation document using typed variables and selection sets (and a reusable named fragment in `03-join-or-traverse`).
- Each `test.mjs` loads `code.graphql`, builds an executable schema with the `graphql` reference library on Node.js, binds deterministic in-memory resolvers over the benchmark fixtures, and prints canonical JSON output.

## Trade-offs

- GraphQL strictly validates field types and selection shapes before execution, eliminating over-fetching across nested relations.
- The query language itself does not define server-side aggregation operators, arbitrary-depth recursion, or relational join algorithms, so grouping and transitive reachability must be exposed explicitly through schema fields and resolvers.
