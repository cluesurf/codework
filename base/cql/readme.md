# CQL

Specify database schemas, equational integrity constraints, schema mappings, and data migrations grounded in category theory with automated theorem proving. Models typesides, schemas, instances, and transforms as algebraic categories and functors, using equational completion and chase algorithms to verify data integration transformations.

## Implementation notes

- Upstream public repository: [CategoricalData/CQL](https://github.com/CategoricalData/CQL).
- CQL is a Java reference implementation of David Spivak's functorial data migration framework supporting equational typesides, schemas, mappings, queries, and instances.
- It connects to JDBC and CSV sources and ships an integrated desktop IDE plus CLI execution.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Automated equational provers verify schema-mapping preservation and data-migration invariants statically.
- Category-theoretic schema definitions and non-commercial BSD-3-Clause licensing restrict drop-in replacement for mainstream SQL tooling.
