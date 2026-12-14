# XQuery

XQuery 3.1 is the W3C functional query and transformation language for XML, JSON, and typed sequences. It extends XPath 3.1 with FLWOR (`for`, `let`, `where`, `group by`, `order by`, `return`) clauses, library modules, maps, and recursive user-defined functions.

## Implementation notes

- Each `code.xq` is a pure XQuery 3.1 library module in namespace `https://code.surf/benchmark`.
- Each `test.xq` imports `code.xq` with `import module`, constructs inline XML fixture elements, calls the module function, and serializes deterministic tab-separated text through `basex`.
- `02-group-aggregate` uses native FLWOR `group by $language` with `count`, `avg`, and a typed `bench:compute-median` helper.
- `03-join-or-traverse` uses a cycle-safe recursive breadth-first function `bench:expand` over XQuery maps joined against machine elements.

## Trade-offs

- Native FLWOR grouping, sorting, and library modules keep query logic and test harnesses strictly separated in one language.
- JVM-based processors such as BaseX incur startup latency on small one-shot invocations compared to native C or Rust CLI tools.
