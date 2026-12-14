# XPath

XPath 3.1 is the W3C expression language for navigating, filtering, aggregating, and folding XML node trees and typed sequences. Compared to XPath 1.0, XPath 3.1 adds `let` bindings, maps, higher-order `sort` and `fold-left` functions, and strict sequence typing.

## Implementation notes

- Each `code.xpath` contains a pure XPath 3.1 expression executed over XML input via `xidel`.
- Each `test.sh` streams an inline XML fixture document to `xidel --silent --xml - --xpath` using the expression loaded from `code.xpath`.
- `02-group-aggregate` computes counts, means, and exact medians with `distinct-values`, `sort`, and `avg`.
- `03-join-or-traverse` performs cycle-safe breadth-first dependency reachability using `fold-left` over immutable maps and joins machine attributes by `machine_id`.

## Trade-offs

- XPath 3.1 handles filtering, maps, and bounded fixed-point folds directly without a separate host language.
- XPath 1.0 processors such as `xmllint` lack maps, `let` bindings, sorting, and higher-order folds, so full query-pack support depends on an XPath 3.1 engine.
