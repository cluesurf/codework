# XML

XML (Extensible Markup Language 1.0) is a W3C hierarchical document and data format using paired opening and closing tags, typed attributes, XML namespaces, and formal schema languages such as XML Schema (XSD).

## Implementation notes

- `01-record-model` encodes the canonical `BenchmarkResult` element in `code.xml` under the `https://code.surf/schema/benchmark/v1` namespace and pairs it with assertion metadata and a failure-status record in `test.xml`.
- `02-roundtrip-contract` defines a complete XSD 1.0 schema in `code.xml` constraining `MachineMetadata`, the `ResultStatus` enumeration, non-negative integer timings, and optional `<errorMessage>`, paired with valid and invalid payloads in `test.xml`.

## Trade-offs

- Namespaces, ordered child elements, and standardized XSD validation provide strong formal contracts for enterprise exchange, while closing tags and attribute/element design choices increase verbosity compared to JSON or binary wire formats.
