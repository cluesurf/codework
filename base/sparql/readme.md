# SPARQL

SPARQL 1.1 is the W3C standard query language for RDF triple graphs. Queries match graph patterns, apply typed filters, aggregate grouped bindings, and traverse arbitrary-length paths with property path expressions.

## Implementation notes

- Each `code.rq` contains a standalone SPARQL 1.1 `SELECT` query executed by Apache Jena's `arq` CLI.
- Each `test.sh` writes a deterministic Turtle RDF graph fixture into a temporary file and passes it alongside `code.rq` to `arq --results=TSV`.
- `03-join-or-traverse` uses the SPARQL 1.1 transitive property path operator `bench:dependsOn+` joined directly against `bench:ranOn` machine triples.

## Trade-offs

- Property paths handle cycle-safe transitive reachability concisely without manual recursive CTE syntax.
- Standard SPARQL 1.1 includes `COUNT` and `AVG` aggregates natively, while exact group medians and shortest path hop counts are outside the base specification and require engine extensions or additional query layers.
