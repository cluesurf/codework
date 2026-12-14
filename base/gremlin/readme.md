# Gremlin

Gremlin is the functional graph traversal language of Apache TinkerPop. Traversals compose step-by-step vertex, edge, filter, projection, grouping, and recursive repeat pipelines that execute across in-memory TinkerGraph instances and distributed graph databases.

## Implementation notes

- Each `code.groovy` defines a pure Gremlin traversal function accepting a `GraphTraversalSource`.
- Each `test.groovy` builds a deterministic in-memory `TinkerGraph`, loads `code.groovy`, executes the traversal, and prints tab-separated rows through the Gremlin console CLI.
- `03-join-or-traverse` uses `repeat(out('depends_on').simplePath()).emit().path().by('name')` to compute cycle-safe transitive reachability and shortest hop counts alongside `out('runs_on')` machine metadata.

## Trade-offs

- Fluent step pipelines handle multi-hop graph traversals and path introspection directly without SQL join boilerplate.
- Exact group medians require post-processing folded property lists in the host Groovy environment, and JVM startup dominates short local runs.
