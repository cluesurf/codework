# PostgreSQL PL/pgSQL Querying

Relational algebra graph traversal record streams and query plans.

## Relational transitive closure

- Feature slug: `relational-transitive-closure`
- Support: built in

Describe reachability by repeatedly composing a relation.

## Declarative joins

- Feature slug: `declarative-joins`
- Support: built in

Combine rows using matching conditions.

## Grouping and aggregation

- Feature slug: `grouping-and-aggregation`
- Support: built in

Compute results for groups defined by key expressions.

## Lateral references

- Feature slug: `lateral-references`
- Support: built in
- Reference: https://wiki.postgresql.org/images/1/19/Becoming_A_SQL_Guru.pdf#page=44

Evaluate a table expression using preceding row bindings.

## Outer joins

- Feature slug: `outer-joins`
- Support: built in

Preserve unmatched rows using missing values.

## Recursive common table expressions

- Feature slug: `recursive-common-table-expressions`
- Support: built in

Iteratively derive rows from an initial query.

## Three valued logic

- Feature slug: `three-valued-logic`
- Support: built in

Propagate unknown separately from true and false.

## Window frames

- Feature slug: `window-frames`
- Support: built in

Bound the neighbors included around the current row.

## Window functions

- Feature slug: `window-functions`
- Support: built in

Compute across related rows while preserving row identity.
