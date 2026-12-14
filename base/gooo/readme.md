# Gooo

Gooo (Go Of Ontology) is an experimental Go-implemented metaprogramming language that represents entities, activities, permitted construction choices, and finite example cases directly in source. An optional local model or deterministic ordering selects from the declared search space, lowers to Go, and saves replay receipts that run without further model calls.

## Implementation notes

- Upstream public repository: [kimjooyoon/meta-ontology-go](https://github.com/kimjooyoon/meta-ontology-go).
- Because Gooo models typed ontological activities projected into Go packages rather than standalone CLI scripts, `01-hello-world` supplies starter `.gooo` activity declarations checked via `gooo check`.
- This is an experimental 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Keeping choices, attempt budgets, and completeness observations in source makes construction choices inspectable and reproducible.
- Finite observations do not prove universal correctness, and broader language coverage remains experimental.
