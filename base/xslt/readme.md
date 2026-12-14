# XSLT

XSLT is a declarative XML transformation language driven by template rules, key indexes, sorting directives, and recursive named templates. The implementations here target pure standard XSLT 1.0 with zero vendor extensions, executed natively by `xsltproc` (`libxslt`).

## Implementation notes

- Each `code.xsl` is a standalone XSLT 1.0 stylesheet emitting plain tab-separated text (`<xsl:output method="text"/>`).
- Each `test.sh` pipes an inline XML fixture document into `xsltproc "$1" -`.
- `02-group-aggregate` uses Muenchian grouping (`<xsl:key>` with `generate-id()`) and sorted `position()` extraction to compute exact group counts, means, and medians.
- `03-join-or-traverse` joins machines through `<xsl:key>` lookups and runs a cycle-safe recursive breadth-first template over frontier strings.

## Trade-offs

- Pure XSLT 1.0 executes natively through `libxslt` with minimal runtime overhead.
- Lack of native maps and sequence types in XSLT 1.0 makes grouping and graph state tracking verbose compared to XSLT 3.0 or XQuery 3.1.
